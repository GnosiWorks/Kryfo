// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import android.content.ClipData
import android.content.ContentResolver
import android.content.Intent
import android.net.Uri
import android.provider.MediaStore
import android.provider.OpenableColumns
import java.io.File
import java.io.InputStream
import java.util.UUID
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicLong
import java.util.concurrent.atomic.AtomicReference

// the phone's own gallery app, as a second way to pick photos. the system
// photo picker answers a plain get-content for images, so this asks for a
// pick from the media store, which a gallery app answers. each photo is
// copied to cache/<uuid>/<name>, where the gallery picker's copies live, so
// the same shred and the same sweeps take it. a photo that is only in the
// cloud can stall its stream for ever: a copy that moves nothing for
// STALL_MS is given up and answered as unreadable
object GalleryPick {
    const val CODE = 7610

    const val PICKED = "picked"
    const val CANCELLED = "cancelled"
    const val UNREADABLE = "unreadable"

    const val STALL_MS = 15_000L
    private const val BLOCK = 64 * 1024

    class Pending(private val send: (Map<String, Any?>) -> Unit) {
        private val sent = AtomicBoolean(false)
        val gone: Boolean get() = sent.get()

        // exactly once, whichever way it ends
        fun reply(state: String, paths: List<String> = emptyList(), missed: Int = 0) {
            if (!sent.compareAndSet(false, true)) return
            if (current === this) current = null
            send(mapOf("state" to state, "paths" to paths, "missed" to missed))
        }
    }

    @Volatile private var current: Pending? = null

    // a newer ask ends one still waiting
    fun begin(send: (Map<String, Any?>) -> Unit): Pending {
        current?.reply(CANCELLED)
        return Pending(send).also { current = it }
    }

    fun take(): Pending? = current

    fun intent(): Intent =
        Intent(Intent.ACTION_PICK).apply {
            // setType alone would drop the media store uri
            setDataAndType(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, "image/*")
            putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
        }

    // no gallery app answers a pick: the file browser, images only
    fun fallback(): Intent =
        Intent(Intent.ACTION_GET_CONTENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "image/*"
            putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
        }

    fun urisOf(data: Intent?): List<Uri> {
        if (data == null) return emptyList()
        val out = LinkedHashSet<Uri>()
        val clip: ClipData? = data.clipData
        if (clip != null) {
            for (i in 0 until clip.itemCount) clip.getItemAt(i).uri?.let { out.add(it) }
        }
        data.data?.let { out.add(it) }
        return out.toList()
    }

    // a name that stays a name: no folders, nothing hidden
    fun safeName(raw: String?, n: Int): String {
        val clean = raw?.trim()?.trimStart('.').orEmpty()
        return if (clean.isEmpty()) "photo_$n.jpg" else Shred.leaf(clean)
    }

    private fun nameOf(cr: ContentResolver, uri: Uri): String? = try {
        cr.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use { c ->
            if (c.moveToFirst() && !c.isNull(0)) c.getString(0) else null
        }
    } catch (e: Exception) {
        null
    }

    // each uri copied, on this thread. a stall answers [p] as unreadable at
    // once and leaves this copy to end on its own and remove what it wrote
    fun copyAll(cr: ContentResolver, cache: File, uris: List<Uri>, p: Pending) {
        val folder = File(cache, UUID.randomUUID().toString())
        val paths = mutableListOf<String>()
        var missed = 0
        for ((i, uri) in uris.withIndex()) {
            if (p.gone) break
            val name = safeName(nameOf(cr, uri), i + 1)
            var dest = File(folder, name)
            var k = 1
            while (dest.exists()) dest = File(folder, "${k++}_$name")
            if (copyOne({ cr.openInputStream(uri) }, dest, p)) paths.add(dest.path) else missed++
        }
        if (p.gone) {
            Shred.tree(folder)
            return
        }
        if (paths.isEmpty()) {
            Shred.tree(folder)
            p.reply(UNREADABLE, missed = missed)
        } else {
            p.reply(PICKED, paths, missed)
        }
    }

    // true when [dest] holds every byte. a watcher gives up after STALL_MS
    // with nothing moved, answers [p] and closes the stream under the copy
    fun copyOne(
        open: () -> InputStream?,
        dest: File,
        p: Pending,
        stallMs: Long = STALL_MS,
    ): Boolean {
        val moved = AtomicLong(System.nanoTime())
        val stream = AtomicReference<InputStream?>(null)
        val done = AtomicBoolean(false)
        val watch = Thread {
            while (!done.get()) {
                try {
                    Thread.sleep(250)
                } catch (e: InterruptedException) {
                    return@Thread
                }
                if (done.get()) return@Thread
                if ((System.nanoTime() - moved.get()) / 1_000_000 > stallMs) {
                    p.reply(UNREADABLE)
                    try { stream.get()?.close() } catch (e: Exception) {}
                    return@Thread
                }
            }
        }
        watch.isDaemon = true
        watch.start()
        var ok = false
        try {
            val input = open() ?: return false
            stream.set(input)
            dest.parentFile?.mkdirs()
            input.use { inp ->
                dest.outputStream().use { out ->
                    val buf = ByteArray(BLOCK)
                    while (true) {
                        val n = inp.read(buf)
                        if (n < 0) break
                        if (p.gone) return false
                        out.write(buf, 0, n)
                        moved.set(System.nanoTime())
                    }
                }
            }
            ok = dest.length() > 0 && !p.gone
            return ok
        } catch (e: Exception) {
            return false
        } finally {
            done.set(true)
            watch.interrupt()
            if (!ok) Shred.file(dest)
        }
    }
}
