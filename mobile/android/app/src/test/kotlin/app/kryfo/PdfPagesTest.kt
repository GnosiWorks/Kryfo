// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import android.app.Application
import android.content.ServiceConnection
import android.os.Build
import android.os.DeadObjectException
import android.os.IBinder
import android.os.Looper
import android.os.Parcel
import android.os.ParcelFileDescriptor
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileInputStream
import java.lang.reflect.Proxy
import java.time.Duration
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import org.junit.After
import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config
import org.robolectric.util.ReflectionHelpers

// the app's end of the pdf pages, against a parse process played here: an
// honest one, one that answers nonsense, one that dies, one that hangs.
// whatever it does, the app hands it a descriptor and nothing else, takes
// back checked numbers and pixels, and never draws the pdf itself
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34], application = Application::class)
class PdfPagesTest {
    private val app: Application = RuntimeEnvironment.getApplication()

    // the parse process: what it does with a call
    private var there: (Int, Parcel, Parcel) -> Unit = { _, _, _ -> }
    private val calls = mutableListOf<Int>()
    private val handed = mutableListOf<ByteArray>()
    private var binds = 0
    private var unbinds = 0
    private var onUnbind: (() -> Unit)? = null
    private var comesUp = true
    private var alive = true

    private val binder = Proxy.newProxyInstance(
        IBinder::class.java.classLoader,
        arrayOf(IBinder::class.java),
    ) { _, m, args ->
        when (m.name) {
            "transact" -> {
                val code = args[0] as Int
                val data = args[1] as Parcel
                val reply = args[2] as Parcel
                synchronized(calls) { calls.add(code) }
                data.setDataPosition(0)
                there(code, data, reply)
                reply.setDataPosition(0)
                true
            }
            "isBinderAlive" -> alive
            "pingBinder", "unlinkToDeath" -> true
            "hashCode" -> 7
            "equals" -> false
            "toString" -> "parse"
            else -> null
        }
    } as IBinder

    private val link = object : ParseLink(app) {
        override fun bind(c: ServiceConnection): Boolean {
            binds++
            alive = true
            if (comesUp) c.onServiceConnected(null, binder)
            return comesUp
        }

        override fun unbind(c: ServiceConnection) {
            unbinds++
            onUnbind?.invoke()
        }
    }

    private lateinit var pages: PdfPages
    private lateinit var pdf: File
    private var sdk = 0

    @Before
    fun setUp() {
        sdk = Build.VERSION.SDK_INT
        pages = PdfPages(app, link)
        pdf = File.createTempFile("in_a", ".pdf", app.cacheDir)
        pdf.writeBytes("%PDF-1.7 the plaintext".toByteArray())
        there = honest()
    }

    @After
    fun tearDown() {
        pages.releaseAll()
        ReflectionHelpers.setStaticField(Build.VERSION::class.java, "SDK_INT", sdk)
    }

    private class Answer : MethodChannel.Result {
        val done = CountDownLatch(1)
        var value: Any? = null
        override fun success(result: Any?) {
            value = result
            done.countDown()
        }

        override fun error(code: String, message: String?, details: Any?) = done.countDown()
        override fun notImplemented() = done.countDown()
    }

    private fun begin(method: String, args: Map<String, Any?>): Answer {
        val a = Answer()
        pages.handle(MethodCall(method, args), a)
        return a
    }

    private fun end(a: Answer): Any? {
        val until = System.currentTimeMillis() + 10_000
        while (a.done.count > 0 && System.currentTimeMillis() < until) {
            shadowOf(Looper.getMainLooper()).idle()
            Thread.sleep(2)
        }
        assertEquals("answered", 0L, a.done.count)
        return a.value
    }

    private fun ask(method: String, args: Map<String, Any?>): Any? = end(begin(method, args))

    private fun open(first: Boolean = false): Any? =
        ask("open", mapOf("path" to pdf.path, "first" to first))

    private fun idOf(opened: Any?): Int = (opened as Map<*, *>)["id"] as Int

    private fun render(id: Int, page: Int = 0, width: Int = 4): Any? =
        ask("render", mapOf("id" to id, "page" to page, "width" to width))

    // a parse process that does what it should: three pages, each pixel
    // the number of its page
    private fun honest(
        pagesThere: Int = 3,
        w: Int? = null,
        h: Int? = null,
        bytes: Int? = null,
    ): (Int, Parcel, Parcel) -> Unit = { code, data, reply ->
        when (code) {
            ParseWire.OPEN -> {
                val fd = data.readFileDescriptor()
                val first = data.readInt() != 0
                // the descriptor and one flag: no path, no name, nothing else
                assertEquals(0, data.dataAvail())
                // robolectric hands over the app's own descriptor, not a
                // copy as android does: read from the start, leave it open
                val from = FileInputStream(fd.fileDescriptor)
                from.channel.position(0)
                handed.add(from.readBytes())
                reply.writeInt(ParseWire.OK)
                reply.writeInt(40 + binds)
                reply.writeInt(pagesThere)
                reply.writeIntArray(IntArray((if (first) 1 else pagesThere) * 2) { 600 + it })
            }
            ParseWire.RENDER -> {
                val id = data.readInt()
                val page = data.readInt()
                val width = data.readInt()
                val pipe = data.readFileDescriptor()
                assertEquals(40 + binds, id)
                val ww = w ?: width
                val hh = h ?: (width * 2)
                reply.writeInt(ParseWire.OK)
                reply.writeInt(ww)
                reply.writeInt(hh)
                ParcelFileDescriptor.AutoCloseOutputStream(pipe).use {
                    it.write(ByteArray(bytes ?: (ww * hh * 4)) { page.toByte() })
                }
            }
            ParseWire.FIND -> {
                data.readInt()
                assertEquals("words", data.readString())
                reply.writeInt(ParseWire.OK)
                reply.writeIntArray(intArrayOf(0, 2))
            }
            else -> reply.writeInt(ParseWire.OK)
        }
    }

    @Test
    fun aPdfOpensThereAndItsPagesComeBack() {
        val o = open() as Map<*, *>
        assertEquals(3, o["pages"])
        assertEquals(listOf(600, 601, 602, 603, 604, 605), o["sizes"])
        // the parse process read the plaintext through what it was handed
        assertEquals(1, handed.size)
        assertArrayEquals(pdf.readBytes(), handed[0])
        val r = render(idOf(o), page = 2, width = 4) as Map<*, *>
        assertEquals(4, r["w"])
        assertEquals(8, r["h"])
        assertArrayEquals(ByteArray(4 * 8 * 4) { 2 }, r["rgba"] as ByteArray)
        assertNull(ask("close", mapOf("id" to idOf(o))))
        assertEquals(listOf(ParseWire.OPEN, ParseWire.RENDER, ParseWire.CLOSE), calls)
        assertEquals(1, binds)
    }

    @Test
    fun aGlanceAsksForTheFirstPageAlone() {
        val o = open(first = true) as Map<*, *>
        assertEquals(3, o["pages"])
        assertEquals(listOf(600, 601), o["sizes"])
    }

    @Test
    fun aPageOutsideTheDocumentNeverLeavesTheApp() {
        val id = idOf(open())
        calls.clear()
        assertNull(render(id, page = 3))
        assertNull(render(id, page = -1))
        assertNull(render(id, width = 0))
        assertNull(render(id + 1))
        assertTrue(calls.isEmpty())
    }

    @Test
    fun anOpenThatAnswersNonsenseIsUnreadable() {
        val lies = listOf<(Parcel) -> Unit>(
            // nothing at all
            { },
            { it.writeInt(0) },
            { it.writeInt(99) },
            { it.writeInt(ParseWire.UNREADABLE) },
            { it.writeInt(ParseWire.GONE) },
            // a yes with nothing behind it
            { it.writeInt(ParseWire.OK) },
            // no pages, too many, a count the sizes do not match
            { it.writeInt(ParseWire.OK); it.writeInt(1); it.writeInt(0); it.writeIntArray(intArrayOf()) },
            {
                it.writeInt(ParseWire.OK); it.writeInt(1); it.writeInt(ParseWire.MOST_PAGES + 1)
                it.writeIntArray(intArrayOf(612, 792))
            },
            { it.writeInt(ParseWire.OK); it.writeInt(1); it.writeInt(2); it.writeIntArray(intArrayOf(612, 792)) },
            // sizes no page has
            { it.writeInt(ParseWire.OK); it.writeInt(1); it.writeInt(1); it.writeIntArray(intArrayOf(0, 792)) },
            { it.writeInt(ParseWire.OK); it.writeInt(1); it.writeInt(1); it.writeIntArray(intArrayOf(612, -1)) },
            {
                it.writeInt(ParseWire.OK); it.writeInt(1); it.writeInt(1)
                it.writeIntArray(intArrayOf(Int.MAX_VALUE, Int.MAX_VALUE))
            },
            { it.writeInt(ParseWire.OK); it.writeInt(1); it.writeInt(1); it.writeString("sizes") },
        )
        for ((i, lie) in lies.withIndex()) {
            there = { _, _, reply -> lie(reply) }
            assertEquals("lie $i", mapOf("error" to "unreadable"), open())
        }
        // none of them left a document behind
        there = honest()
        calls.clear()
        for (id in 1..lies.size) assertNull(render(id))
        assertTrue(calls.isEmpty())
    }

    @Test
    fun aPdfWithAPasswordIsLocked() {
        there = { _, _, reply -> reply.writeInt(ParseWire.LOCKED) }
        assertEquals(mapOf("error" to "locked"), open())
    }

    @Test
    fun aPageThatAnswersNonsenseIsNotDrawn() {
        val id = idOf(open())
        // wider than asked, too many pixels, no height, a product that wraps
        for ((w, h) in listOf(5 to 8, 4 to 2_000_000, 4 to 0, -4 to -8, 65536 to 65536)) {
            there = honest(w = w, h = h, bytes = 16)
            assertNull("$w x $h", render(id, width = 4))
        }
        there = { _, _, reply -> reply.writeInt(ParseWire.UNREADABLE) }
        assertNull(render(id))
        there = { _, _, reply -> reply.writeInt(ParseWire.GONE) }
        assertNull(render(id))
        there = { _, _, _ -> }
        assertNull(render(id))
        // the document is still there for an honest page
        there = honest()
        assertEquals(4, (render(id) as Map<*, *>)["w"])
        assertEquals(1, binds)
    }

    @Test
    fun pixelsThatStopShortAreADeath() {
        val id = idOf(open())
        there = honest(bytes = 4 * 8 * 4 - 1)
        assertEquals(mapOf("error" to "died"), render(id))
        assertEquals(1, unbinds)
    }

    @Test
    fun theProcessDyingOnOpenIsSaidSo() {
        there = { _, _, _ -> throw DeadObjectException() }
        assertEquals(mapOf("error" to "died"), open())
        // nothing of the dead one is kept: the next pdf gets a fresh process
        assertEquals(1, unbinds)
        there = honest()
        assertEquals(3, (open() as Map<*, *>)["pages"])
        assertEquals(2, binds)
    }

    @Test
    fun aDeathOnOnePdfLeavesTheOtherOpen() {
        val good = idOf(open())
        val bad = idOf(open())
        val was = honest()
        there = { code, data, reply ->
            if (code == ParseWire.RENDER) throw DeadObjectException()
            was(code, data, reply)
        }
        assertEquals(mapOf("error" to "died"), render(bad))
        // the other is opened again in the fresh process, from the
        // descriptor the app kept, and draws
        there = honest()
        calls.clear()
        handed.clear()
        val r = render(good, page = 1) as Map<*, *>
        assertEquals(4, r["w"])
        assertEquals(listOf(ParseWire.OPEN, ParseWire.RENDER), calls)
        assertArrayEquals(pdf.readBytes(), handed[0])
        assertEquals(2, binds)
        // a document that comes back with other pages is not the same one
        there = { _, _, _ -> throw DeadObjectException() }
        assertEquals(mapOf("error" to "died"), render(good))
        there = honest(pagesThere = 9)
        assertNull(render(good))
    }

    @Test
    fun theLockEndsTheProcessAtOnceAndBlamesNoFile() {
        val id = idOf(open())
        val inside = CountDownLatch(1)
        val gone = CountDownLatch(1)
        onUnbind = { gone.countDown() }
        there = { _, _, _ ->
            // a page still drawing when the lock goes up
            inside.countDown()
            gone.await(10, TimeUnit.SECONDS)
            throw DeadObjectException()
        }
        val page = begin("render", mapOf("id" to id, "page" to 0, "width" to 4))
        assertTrue(inside.await(10, TimeUnit.SECONDS))
        assertNull(ask("shut", mapOf()))
        assertEquals(1, unbinds)
        // let go on purpose: no "died", so dart leaves no mark
        assertNull(end(page))
        // and nothing is open any more
        there = honest()
        calls.clear()
        assertNull(render(id))
        assertTrue(calls.isEmpty())
    }

    @Test
    fun aPageThatHangsIsCutOffAndSaidToHaveDied() {
        val id = idOf(open())
        val inside = CountDownLatch(1)
        val gone = CountDownLatch(1)
        onUnbind = { gone.countDown() }
        there = { _, _, _ ->
            inside.countDown()
            gone.await(10, TimeUnit.SECONDS)
            throw DeadObjectException()
        }
        val page = begin("render", mapOf("id" to id, "page" to 0, "width" to 4))
        assertTrue(inside.await(10, TimeUnit.SECONDS))
        shadowOf(Looper.getMainLooper()).idleFor(Duration.ofMillis(ParseWire.RENDER_MS - 1))
        assertEquals(0, unbinds)
        shadowOf(Looper.getMainLooper()).idleFor(Duration.ofMillis(2))
        assertEquals(1, unbinds)
        assertEquals(mapOf("error" to "died"), end(page))
    }

    @Test
    fun callsQueuedBeforeTheLockStartNoProcess() {
        val id = idOf(open())
        val inside = CountDownLatch(1)
        val gone = CountDownLatch(1)
        onUnbind = { gone.countDown() }
        there = { _, _, _ ->
            inside.countDown()
            gone.await(10, TimeUnit.SECONDS)
            throw DeadObjectException()
        }
        val first = begin("render", mapOf("id" to id, "page" to 0, "width" to 4))
        assertTrue(inside.await(10, TimeUnit.SECONDS))
        // queued behind the page that is drawing
        val queued = begin("render", mapOf("id" to id, "page" to 1, "width" to 4))
        there = honest()
        assertNull(ask("shut", mapOf()))
        assertNull(end(first))
        assertNull(end(queued))
        // nothing was bound again after the lock
        assertEquals(1, binds)
    }

    @Test
    fun aSearchPastItsTimeFindsNothingAndBlamesNoFile() {
        ReflectionHelpers.setStaticField(Build.VERSION::class.java, "SDK_INT", 35)
        val id = idOf(open())
        val inside = CountDownLatch(1)
        val gone = CountDownLatch(1)
        onUnbind = { gone.countDown() }
        there = { _, _, _ ->
            inside.countDown()
            gone.await(10, TimeUnit.SECONDS)
            throw DeadObjectException()
        }
        val find = begin("find", mapOf("id" to id, "words" to "words"))
        assertTrue(inside.await(10, TimeUnit.SECONDS))
        shadowOf(Looper.getMainLooper()).idleFor(Duration.ofMillis(ParseWire.FIND_MS + 1))
        assertEquals(1, unbinds)
        assertEquals(listOf<Int>(), end(find))
        // the next call opens it again in a fresh process
        there = honest()
        assertEquals(4, (render(id) as Map<*, *>)["w"])
        assertEquals(2, binds)
    }

    @Test
    fun withNothingOpenTheProcessIsLetGo() {
        val id = idOf(open())
        shadowOf(Looper.getMainLooper()).idleFor(Duration.ofMinutes(5))
        assertEquals(0, unbinds)
        ask("close", mapOf("id" to id))
        shadowOf(Looper.getMainLooper()).idleFor(Duration.ofSeconds(29))
        assertEquals(0, unbinds)
        shadowOf(Looper.getMainLooper()).idleFor(Duration.ofSeconds(2))
        // the worker lets it go
        val until = System.currentTimeMillis() + 5_000
        while (unbinds == 0 && System.currentTimeMillis() < until) Thread.sleep(2)
        assertEquals(1, unbinds)
        // the next pdf starts a fresh one
        assertEquals(3, (open() as Map<*, *>)["pages"])
        assertEquals(2, binds)
    }

    @Test
    fun aProcessThatWentWhileNothingRanBlamesNoFile() {
        val id = idOf(open())
        // android took it for its memory, and the app has not heard yet
        alive = false
        there = { code, data, reply ->
            if (!alive) throw DeadObjectException()
            honest()(code, data, reply)
        }
        calls.clear()
        val r = render(id) as Map<*, *>
        assert(r["error"] == null)
        assertEquals(4, r["w"])
        // a fresh process, the document opened in it again
        assertEquals(listOf(ParseWire.OPEN, ParseWire.RENDER), calls)
        assertEquals(2, binds)
    }

    @Test
    fun aProcessThatWillNotStartIsUnreadableNotInTheApp() {
        comesUp = false
        assertEquals(mapOf("error" to "unreadable"), open())
        assertTrue(calls.isEmpty())
    }

    @Test
    fun aSearchTakesOnlyPagesOfTheDocument() {
        val id = idOf(open())
        // before android 15 the renderer reads no text: nothing is asked
        calls.clear()
        assertEquals(listOf<Int>(), ask("find", mapOf("id" to id, "words" to "words")))
        assertTrue(calls.isEmpty())
        ReflectionHelpers.setStaticField(Build.VERSION::class.java, "SDK_INT", 35)
        assertEquals(listOf(0, 2), ask("find", mapOf("id" to id, "words" to "words")))
        assertEquals(listOf<Int>(), ask("find", mapOf("id" to id, "words" to "  ")))
        for (hits in listOf(intArrayOf(3), intArrayOf(2, 0), intArrayOf(-1), intArrayOf(0, 0, 1, 2))) {
            there = { _, _, reply ->
                reply.writeInt(ParseWire.OK)
                reply.writeIntArray(hits)
            }
            assertEquals(listOf<Int>(), ask("find", mapOf("id" to id, "words" to "words")))
        }
        there = { _, _, _ -> throw DeadObjectException() }
        assertEquals(mapOf("error" to "died"), ask("find", mapOf("id" to id, "words" to "words")))
    }
}
