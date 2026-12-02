// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import java.io.ByteArrayInputStream
import java.io.File
import java.io.IOException
import java.io.InputStream
import java.nio.file.Files
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class GalleryPickTest {
    private fun dir(): File = Files.createTempDirectory("gp").toFile()

    private fun pending(into: MutableList<Map<String, Any?>>) =
        GalleryPick.begin { into.add(it) }

    @Test
    fun aReadableStreamIsCopiedWhole() {
        val got = mutableListOf<Map<String, Any?>>()
        val p = pending(got)
        val dest = File(dir(), "a/photo.jpg")
        val bytes = ByteArray(200_000) { (it % 251).toByte() }
        assertTrue(GalleryPick.copyOne({ ByteArrayInputStream(bytes) }, dest, p))
        assertTrue(dest.readBytes().contentEquals(bytes))
        assertTrue(got.isEmpty())
    }

    @Test
    fun anEmptyOrMissingStreamIsNotAPhoto() {
        val p = pending(mutableListOf())
        val d = dir()
        assertFalse(GalleryPick.copyOne({ ByteArrayInputStream(ByteArray(0)) }, File(d, "e.jpg"), p))
        assertFalse(File(d, "e.jpg").exists())
        assertFalse(GalleryPick.copyOne({ null }, File(d, "n.jpg"), p))
        assertFalse(GalleryPick.copyOne({ throw SecurityException("no") }, File(d, "s.jpg"), p))
    }

    // a cloud photo's stream that never moves: answered as unreadable, and
    // what was written goes
    @Test
    fun aStalledStreamIsGivenUp() {
        val got = mutableListOf<Map<String, Any?>>()
        val p = pending(got)
        val dest = File(dir(), "stall.jpg")
        val stuck = object : InputStream() {
            @Volatile var closed = false
            var sent = 0
            override fun read(): Int = throw IOException()
            override fun read(b: ByteArray, off: Int, len: Int): Int {
                if (sent == 0) {
                    sent = 1
                    b[off] = 1
                    return 1
                }
                while (!closed) Thread.sleep(20)
                throw IOException("closed")
            }
            override fun close() {
                closed = true
            }
        }
        val t0 = System.nanoTime()
        assertFalse(GalleryPick.copyOne({ stuck }, dest, p, stallMs = 400))
        assertTrue((System.nanoTime() - t0) / 1_000_000 < 5_000)
        assertEquals(GalleryPick.UNREADABLE, got.single()["state"])
        assertFalse(dest.exists())
    }

    @Test
    fun oneAnswerOnly() {
        val got = mutableListOf<Map<String, Any?>>()
        val p = pending(got)
        p.reply(GalleryPick.UNREADABLE)
        p.reply(GalleryPick.PICKED, listOf("/x"))
        assertEquals(1, got.size)
        assertTrue(p.gone)
    }

    @Test
    fun aNewAskEndsTheOldOne() {
        val old = mutableListOf<Map<String, Any?>>()
        GalleryPick.begin { old.add(it) }
        val now = GalleryPick.begin { }
        assertEquals(GalleryPick.CANCELLED, old.single()["state"])
        assertTrue(GalleryPick.take() === now)
    }

    @Test
    fun namesStayNames() {
        assertEquals("photo_3.jpg", GalleryPick.safeName(null, 3))
        assertEquals("photo_1.jpg", GalleryPick.safeName("...", 1))
        assertEquals("IMG_1.jpg", GalleryPick.safeName("IMG_1.jpg", 1))
        assertEquals("_etc_x.jpg", GalleryPick.safeName("../etc/x.jpg", 1).trimStart('.'))
        assertFalse(GalleryPick.safeName("a/b.jpg", 1).contains('/'))
    }
}
