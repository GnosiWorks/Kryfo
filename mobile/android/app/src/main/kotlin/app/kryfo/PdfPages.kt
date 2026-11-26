// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import android.content.Context
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.ParcelFileDescriptor
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.EOFException
import java.io.File
import java.util.concurrent.Executors

// pdf pages drawn by the phone's own renderer, so no pdf library to vendor
// and trust, and never in this process: the renderer runs in the parse
// process (ParseService), which holds nothing of the app. dart hands over
// the file's plaintext as memory (an anonymous file it zeroes after), this
// passes it on as a read-only descriptor, and pages come back as numbers
// and pixels, each checked here (ParseWire). a pdf that kills or hangs the
// renderer costs that process, and dart marks the file ("died").
// one thread: the renderer opens one page at a time
class PdfPages(app: Context, private val link: ParseLink = ParseLink(app)) {
    // the app's descriptor stays open with the document, so a fresh parse
    // process can be handed it again after another file took the last down
    private class Doc(
        val fd: ParcelFileDescriptor,
        val first: Boolean,
        val pages: Int,
        var remote: Int,
        var gen: Int,
    )

    private class Opened(val remote: Int, val pages: Int, val sizes: IntArray)

    // the parse process said no: LOCKED or UNREADABLE
    private class Refused(val status: Int) : Exception()

    private val docs = HashMap<Int, Doc>()
    private var next = 1
    private val worker = Executors.newSingleThreadExecutor()

    // locks so far: a call queued before the last one is not run
    @Volatile
    private var shuts = 0
    private val main = Handler(Looper.getMainLooper())

    // with no document open for this long the parse process is let go
    private val idleMs = 30_000L
    private val idle = Runnable {
        later {
            if (docs.isEmpty()) link.letGo()
        }
    }

    private fun later(work: () -> Unit) {
        try {
            worker.execute(work)
        } catch (_: Exception) {
            // the screen went with its worker
        }
    }

    fun handle(call: MethodCall, result: MethodChannel.Result) {
        if (worker.isShutdown) {
            result.success(null)
            return
        }
        // the lock: at once, not behind a page that is still drawing
        if (call.method == "shut") {
            shuts++
            link.letGo()
            later { forgetAll() }
            result.success(null)
            return
        }
        val at = shuts
        worker.execute {
            val answer: Any? = try {
                // queued before the lock: no fresh parse process for it
                if (at != shuts) null else when (call.method) {
                    "open" -> open(
                        call.argument<String>("path"),
                        call.argument<Boolean>("first") == true,
                    )
                    "render" -> render(
                        call.argument<Number>("id")?.toInt(),
                        call.argument<Number>("page")?.toInt() ?: 0,
                        call.argument<Number>("width")?.toInt() ?: 0,
                    )
                    "find" -> find(
                        call.argument<Number>("id")?.toInt(),
                        call.argument<String>("words") ?: "",
                    )
                    "close" -> {
                        close(call.argument<Number>("id")?.toInt())
                        null
                    }
                    "picture" -> picture(
                        call.argument<String>("path"),
                        call.argument<Number>("edge")?.toInt() ?: 0,
                    )
                    else -> NotImplemented
                }
            } catch (e: ParseLink.TimedOut) {
                // a long search on an honest pdf: no hits, no mark
                if (call.method == "find") emptyList<Int>() else mapOf("error" to "died")
            } catch (e: ParseLink.Died) {
                // the file in flight took the renderer down, or hung it
                mapOf("error" to "died")
            } catch (e: ParseLink.LetGo) {
                null
            } catch (e: Refused) {
                // locked: a pdf with a password, the renderer does not open those
                mapOf("error" to if (e.status == ParseWire.LOCKED) "locked" else "unreadable")
            } catch (e: Exception) {
                mapOf("error" to "unreadable")
            }
            main.post {
                if (answer === NotImplemented) result.notImplemented() else result.success(answer)
            }
        }
    }

    private object NotImplemented

    // the document in the parse process: its number there, its pages and
    // their sizes, checked. null when no parse process came up
    private fun openThere(fd: ParcelFileDescriptor, first: Boolean): Opened? =
        link.call(
            ParseWire.OPEN,
            ParseWire.OPEN_MS,
            {
                it.writeFileDescriptor(fd.fileDescriptor)
                it.writeInt(if (first) 1 else 0)
            },
        ) { r ->
            val status = r.readInt()
            if (status != ParseWire.OK) {
                throw Refused(if (status == ParseWire.LOCKED) status else ParseWire.UNREADABLE)
            }
            val remote = r.readInt()
            val pages = r.readInt()
            val sizes = r.createIntArray()
            if (!ParseWire.opened(pages, sizes, first)) throw Refused(ParseWire.UNREADABLE)
            Opened(remote, pages, sizes!!)
        }

    // [first]: only the first page's size, for a bubble's glance
    private fun open(path: String?, first: Boolean): Any? {
        if (path == null) return null
        main.removeCallbacks(idle)
        var fd: ParcelFileDescriptor? = null
        val o = try {
            fd = ParcelFileDescriptor.open(File(path), ParcelFileDescriptor.MODE_READ_ONLY)
            openThere(fd, first) ?: throw Refused(ParseWire.UNREADABLE)
        } catch (e: Exception) {
            try { fd?.close() } catch (_: Exception) {}
            rest()
            throw e
        }
        val id = next++
        docs[id] = Doc(fd!!, first, o.pages, o.remote, link.gen)
        return mapOf(
            "id" to id,
            "pages" to o.pages,
            "sizes" to o.sizes.toList(),
            "find" to (Build.VERSION.SDK_INT >= 35),
        )
    }

    // [d] in the parse process that is up now: opened again from the app's
    // descriptor when the one it was opened in is gone. false when it will
    // not open there as the same document
    private fun there(d: Doc): Boolean {
        val gen = link.ready() ?: return false
        if (d.gen == gen) return true
        val o = openThere(d.fd, d.first) ?: return false
        if (o.pages != d.pages) return false
        d.remote = o.remote
        d.gen = link.gen
        return true
    }

    private fun render(id: Int?, page: Int, width: Int): Any? {
        val d = id?.let { docs[it] } ?: return null
        if (page < 0 || page >= d.pages || width <= 0) return null
        if (!there(d)) return null
        val pipe = ParcelFileDescriptor.createPipe()
        try {
            return link.call(
                ParseWire.RENDER,
                ParseWire.RENDER_MS,
                {
                    it.writeInt(d.remote)
                    it.writeInt(page)
                    it.writeInt(width)
                    it.writeFileDescriptor(pipe[1].fileDescriptor)
                },
            ) { r ->
                // ours goes, so the pipe ends when the parse process's end does
                try { pipe[1].close() } catch (_: Exception) {}
                if (r.readInt() != ParseWire.OK) return@call null
                val w = r.readInt()
                val h = r.readInt()
                if (!ParseWire.drawn(w, h, width)) return@call null
                val rgba = ByteArray(w * h * 4)
                ParcelFileDescriptor.AutoCloseInputStream(pipe[0]).use { from ->
                    var at = 0
                    while (at < rgba.size) {
                        val n = from.read(rgba, at, rgba.size - at)
                        if (n < 0) throw EOFException()
                        at += n
                    }
                }
                mapOf("w" to w, "h" to h, "rgba" to rgba)
            }
        } finally {
            for (end in pipe) {
                try { end.close() } catch (_: Exception) {}
            }
        }
    }

    // a heic or an avif drawn in the parse process, [edge] on its long side
    // at most: its size and pixels, checked here. nothing stays open
    private fun picture(path: String?, edge: Int): Any? {
        if (path == null || edge <= 0) return null
        main.removeCallbacks(idle)
        val fd = ParcelFileDescriptor.open(File(path), ParcelFileDescriptor.MODE_READ_ONLY)
        val pipe = ParcelFileDescriptor.createPipe()
        try {
            return link.call(
                ParseWire.PICTURE,
                ParseWire.PICTURE_MS,
                {
                    it.writeFileDescriptor(fd.fileDescriptor)
                    it.writeInt(edge)
                    it.writeFileDescriptor(pipe[1].fileDescriptor)
                },
            ) { r ->
                try { pipe[1].close() } catch (_: Exception) {}
                if (r.readInt() != ParseWire.OK) throw Refused(ParseWire.UNREADABLE)
                val w = r.readInt()
                val h = r.readInt()
                if (!ParseWire.pictured(w, h, edge)) throw Refused(ParseWire.UNREADABLE)
                val rgba = ByteArray(w * h * 4)
                ParcelFileDescriptor.AutoCloseInputStream(pipe[0]).use { from ->
                    var at = 0
                    while (at < rgba.size) {
                        val n = from.read(rgba, at, rgba.size - at)
                        if (n < 0) throw EOFException()
                        at += n
                    }
                }
                mapOf("w" to w, "h" to h, "rgba" to rgba)
            } ?: throw Refused(ParseWire.UNREADABLE)
        } finally {
            try { fd.close() } catch (_: Exception) {}
            for (end in pipe) {
                try { end.close() } catch (_: Exception) {}
            }
            rest()
        }
    }

    // the pages the words are on, in order. only where the renderer reads
    // a page's text (android 15 and later)
    private fun find(id: Int?, words: String): Any? {
        val d = id?.let { docs[it] } ?: return null
        if (Build.VERSION.SDK_INT < 35 || words.isBlank()) return emptyList<Int>()
        if (!there(d)) return emptyList<Int>()
        return link.call(
            ParseWire.FIND,
            ParseWire.FIND_MS,
            {
                it.writeInt(d.remote)
                it.writeString(words)
            },
        ) { r ->
            if (r.readInt() != ParseWire.OK) null else ParseWire.found(r.createIntArray(), d.pages)
        } ?: emptyList<Int>()
    }

    private fun close(id: Int?) {
        val d = id?.let { docs.remove(it) } ?: return
        try { d.fd.close() } catch (_: Exception) {}
        // only a process that is up and still holds it is told
        if (link.gen == d.gen && link.up()) {
            try {
                link.call(ParseWire.CLOSE, ParseWire.CLOSE_MS, { it.writeInt(d.remote) }) { }
            } catch (_: Exception) {
                // it went first
            }
        }
        rest()
    }

    // nothing open: the parse process goes after a while
    private fun rest() {
        main.removeCallbacks(idle)
        if (docs.isEmpty()) main.postDelayed(idle, idleMs)
    }

    private fun forgetAll() {
        for (d in docs.values) {
            try { d.fd.close() } catch (_: Exception) {}
        }
        docs.clear()
    }

    fun releaseAll() {
        main.removeCallbacks(idle)
        link.letGo()
        later { forgetAll() }
        worker.shutdown()
    }
}
