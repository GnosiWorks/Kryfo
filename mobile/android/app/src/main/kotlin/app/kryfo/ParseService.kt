// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import android.app.Service
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.Color
import android.graphics.ImageDecoder
import android.graphics.pdf.PdfRenderer
import android.os.Binder
import android.os.Build
import android.os.IBinder
import android.os.Parcel
import android.os.ParcelFileDescriptor
import android.os.Process
import androidx.annotation.RequiresApi
import java.nio.ByteBuffer
import java.util.concurrent.Executors

// reads the files nobody vouches for, away from the app: an isolated
// process (the manifest) with a uid of its own, so no data folder, no
// keystore keys, no network and almost no system services. flutter, the
// engine and libsignal never start here (HaloApplication). a pdf comes in
// as a read-only descriptor and leaves as page sizes and pixels; a file
// that breaks the renderer breaks this process, not the app
class ParseService : Service() {
    companion object {
        // the application skips its own start in this process. by name, and
        // by the uid android gives isolated processes (90000 to 99999)
        fun inOwnProcess(): Boolean =
            Process.myUid() % 100_000 >= 90_000 || currentProcessName().endsWith(ParseWire.PROCESS)
    }

    private class Doc(val fd: ParcelFileDescriptor, val r: PdfRenderer)

    private val docs = HashMap<Int, Doc>()
    private var next = 1

    // pixels go down a pipe after the answer, so the caller is reading by
    // the time the pipe fills
    private val pipes = Executors.newCachedThreadPool()

    private val binder = object : Binder() {
        override fun onTransact(code: Int, data: Parcel, reply: Parcel?, flags: Int): Boolean {
            if (code < ParseWire.OPEN || code > ParseWire.PICTURE) {
                return super.onTransact(code, data, reply, flags)
            }
            val out = reply ?: return true
            // one call at a time: the renderer opens one page at a time
            synchronized(docs) {
                try {
                    when (code) {
                        ParseWire.OPEN -> open(data, out)
                        ParseWire.RENDER -> render(data, out)
                        ParseWire.FIND -> find(data, out)
                        ParseWire.PICTURE -> picture(data, out)
                        else -> {
                            close(data.readInt())
                            out.writeInt(ParseWire.OK)
                        }
                    }
                } catch (e: SecurityException) {
                    // a pdf with a password: the renderer does not open those
                    answer(out, ParseWire.LOCKED)
                } catch (e: Exception) {
                    answer(out, ParseWire.UNREADABLE)
                }
            }
            return true
        }
    }

    private fun answer(out: Parcel, status: Int) {
        out.setDataPosition(0)
        out.setDataSize(0)
        out.writeInt(status)
    }

    override fun onBind(intent: Intent?): IBinder = binder

    override fun onUnbind(intent: Intent?): Boolean {
        end()
        return false
    }

    override fun onDestroy() {
        end()
        super.onDestroy()
    }

    // the app let go: nothing read here outlives it
    private fun end() {
        Process.killProcess(Process.myPid())
    }

    // [first]: only the first page's size, for a bubble's glance. the
    // document is kept only once every size is read, and closed on a throw
    private fun open(data: Parcel, out: Parcel) {
        val fd = data.readFileDescriptor() ?: throw IllegalStateException("fd")
        val first = data.readInt() != 0
        val r = try {
            PdfRenderer(fd)
        } catch (e: Exception) {
            fd.close()
            throw e
        }
        val sizes = IntArray((if (first) 1 else r.pageCount.coerceIn(0, ParseWire.MOST_PAGES)) * 2)
        try {
            if (r.pageCount <= 0 || r.pageCount > ParseWire.MOST_PAGES) {
                throw IllegalStateException("pages")
            }
            for (i in 0 until sizes.size / 2) {
                r.openPage(i).use {
                    sizes[i * 2] = it.width
                    sizes[i * 2 + 1] = it.height
                }
            }
        } catch (e: Exception) {
            try { r.close() } catch (_: Exception) {}
            try { fd.close() } catch (_: Exception) {}
            throw e
        }
        val id = next++
        docs[id] = Doc(fd, r)
        out.writeInt(ParseWire.OK)
        out.writeInt(id)
        out.writeInt(r.pageCount)
        out.writeIntArray(sizes)
    }

    private fun render(data: Parcel, out: Parcel) {
        val id = data.readInt()
        val page = data.readInt()
        val width = data.readInt()
        val pipe = data.readFileDescriptor() ?: throw IllegalStateException("pipe")
        var handed = false
        try {
            val d = docs[id]
            if (d == null) {
                out.writeInt(ParseWire.GONE)
                return
            }
            if (page < 0 || page >= d.r.pageCount || width <= 0) {
                throw IllegalStateException("page")
            }
            d.r.openPage(page).use { p ->
                var w = width
                var h = (width.toLong() * p.height / p.width.coerceAtLeast(1))
                    .coerceIn(1, Int.MAX_VALUE.toLong()).toInt()
                if (w.toLong() * h > ParseWire.MOST_PIXELS) {
                    val k = Math.sqrt(ParseWire.MOST_PIXELS.toDouble() / (w.toLong() * h))
                    w = (w * k).toInt().coerceAtLeast(1)
                    h = (h * k).toInt().coerceAtLeast(1)
                }
                val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
                val pixels = try {
                    // a page without a ground of its own is paper white
                    bmp.eraseColor(Color.WHITE)
                    p.render(bmp, null, null, PdfRenderer.Page.RENDER_MODE_FOR_DISPLAY)
                    val buf = ByteBuffer.allocate(bmp.byteCount)
                    bmp.copyPixelsToBuffer(buf)
                    buf.array()
                } finally {
                    bmp.recycle()
                }
                out.writeInt(ParseWire.OK)
                out.writeInt(w)
                out.writeInt(h)
                handed = true
                pipes.execute {
                    try {
                        ParcelFileDescriptor.AutoCloseOutputStream(pipe).use { it.write(pixels) }
                    } catch (_: Exception) {
                        // the app stopped reading
                    }
                }
            }
        } finally {
            if (!handed) {
                try { pipe.close() } catch (_: Exception) {}
            }
        }
    }

    // the pages the words are on, in order. only where the renderer reads
    // a page's text (android 15 and later)
    private fun find(data: Parcel, out: Parcel) {
        val id = data.readInt()
        val words = data.readString() ?: ""
        val d = docs[id]
        if (d == null) {
            out.writeInt(ParseWire.GONE)
            return
        }
        val hits = ArrayList<Int>()
        if (Build.VERSION.SDK_INT >= 35 && words.isNotBlank()) {
            for (i in 0 until d.r.pageCount) {
                d.r.openPage(i).use { p ->
                    if (p.searchText(words).isNotEmpty()) hits.add(i)
                }
            }
        }
        out.writeInt(ParseWire.OK)
        out.writeIntArray(hits.toIntArray())
    }

    // a heic or an avif drawn by the phone's own decoder, here and nowhere
    // else: in at most [edge] on its long side, out as pixels down the pipe.
    // a decoder that cannot (an older android, a kind it does not know, a
    // service it may not reach from here) answers UNREADABLE
    private fun picture(data: Parcel, out: Parcel) {
        val fd = data.readFileDescriptor() ?: throw IllegalStateException("fd")
        val edge = data.readInt()
        val pipe = data.readFileDescriptor()
        if (pipe == null) {
            fd.close()
            throw IllegalStateException("pipe")
        }
        var handed = false
        try {
            if (Build.VERSION.SDK_INT < 28 || edge <= 0) {
                answer(out, ParseWire.UNREADABLE)
                return
            }
            val bytes = ParcelFileDescriptor.AutoCloseInputStream(fd).use { s ->
                val buf = java.io.ByteArrayOutputStream()
                val chunk = ByteArray(64 * 1024)
                while (true) {
                    val n = s.read(chunk)
                    if (n < 0) break
                    buf.write(chunk, 0, n)
                    if (buf.size() > ParseWire.MOST_PICTURE_BYTES) {
                        throw IllegalStateException("size")
                    }
                }
                buf.toByteArray()
            }
            val decoded = decodeApart(bytes, edge)
            val bmp = if (decoded.config == Bitmap.Config.ARGB_8888) {
                decoded
            } else {
                decoded.copy(Bitmap.Config.ARGB_8888, false).also { decoded.recycle() }
            }
            val w = bmp.width
            val h = bmp.height
            val pixels = try {
                if (!ParseWire.pictured(w, h, edge)) throw IllegalStateException("size")
                val buf = ByteBuffer.allocate(bmp.byteCount)
                bmp.copyPixelsToBuffer(buf)
                buf.array()
            } finally {
                bmp.recycle()
            }
            out.writeInt(ParseWire.OK)
            out.writeInt(w)
            out.writeInt(h)
            handed = true
            pipes.execute {
                try {
                    ParcelFileDescriptor.AutoCloseOutputStream(pipe).use { it.write(pixels) }
                } catch (_: Exception) {
                    // the app stopped reading
                }
            }
        } finally {
            try { fd.close() } catch (_: Exception) {}
            if (!handed) {
                try { pipe.close() } catch (_: Exception) {}
            }
        }
    }

    @RequiresApi(28)
    private fun decodeApart(bytes: ByteArray, edge: Int): Bitmap {
        val src = ImageDecoder.createSource(ByteBuffer.wrap(bytes))
        return ImageDecoder.decodeBitmap(src) { d, info, _ ->
            val w = info.size.width
            val h = info.size.height
            if (w <= 0 || h <= 0 || w > ParseWire.MOST_PICTURE_SIDE || h > ParseWire.MOST_PICTURE_SIDE) {
                throw IllegalStateException("side")
            }
            var k = Math.min(1.0, edge.toDouble() / Math.max(w, h))
            if (w * k * h * k > ParseWire.MOST_PIXELS) {
                k = Math.sqrt(ParseWire.MOST_PIXELS.toDouble() / (w.toLong() * h))
            }
            d.setTargetSize(Math.max(1, (w * k).toInt()), Math.max(1, (h * k).toInt()))
            d.allocator = ImageDecoder.ALLOCATOR_SOFTWARE
            d.isMutableRequired = false
        }
    }

    private fun close(id: Int) {
        val d = docs.remove(id) ?: return
        try { d.r.close() } catch (_: Exception) {}
        try { d.fd.close() } catch (_: Exception) {}
    }
}
