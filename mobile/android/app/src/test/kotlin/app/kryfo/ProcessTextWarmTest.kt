// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import io.flutter.plugin.common.MethodChannel
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class ProcessTextWarmTest {
    private class Fake : ProcessTextWarm.Source {
        var asked = 0
        var askedOn: Thread? = null
        val acted = mutableListOf<String>()
        override fun queryTextActions(): Map<String, String> {
            asked++
            askedOn = Thread.currentThread()
            return mapOf("a.Translate" to "Translate")
        }

        override fun processTextAction(
            id: String,
            text: String,
            readOnly: Boolean,
            result: MethodChannel.Result,
        ) {
            acted += id
        }
    }

    private val later = mutableListOf<Runnable>()

    @Test
    fun theSlowListIsNeverReadOnTheCallersThread() {
        val src = Fake()
        val warm = ProcessTextWarm(src) { later += it }
        // a chat opens before the background read is done: nothing to wait for
        assertEquals(emptyMap<String, String>(), warm.queryTextActions())
        assertEquals(0, src.asked)
        val bg = Thread { later.forEach { it.run() } }
        bg.start()
        bg.join()
        assertEquals(1, src.asked)
        assertTrue(src.askedOn === bg)
    }

    @Test
    fun onceReadTheListIsThere() {
        val src = Fake()
        val warm = ProcessTextWarm(src) { it.run() }
        assertEquals(mapOf("a.Translate" to "Translate"), warm.queryTextActions())
        // the plugin keeps its own copy: asking again stays cheap
        assertEquals(2, src.asked)
    }

    @Test
    fun aPickedActionGoesToThePlugin() {
        val src = Fake()
        val warm = ProcessTextWarm(src) { it.run() }
        warm.processTextAction("a.Translate", "hi", false, NoResult)
        assertEquals(listOf("a.Translate"), src.acted)
    }

    @Test
    fun aReadThatFailsLeavesTheMenuWithoutIt() {
        val warm = ProcessTextWarm(object : ProcessTextWarm.Source {
            override fun queryTextActions(): Map<String, String> = throw SecurityException("no")
            override fun processTextAction(
                id: String,
                text: String,
                readOnly: Boolean,
                result: MethodChannel.Result,
            ) {}
        }) { it.run() }
        assertEquals(emptyMap<String, String>(), warm.queryTextActions())
    }

    private object NoResult : MethodChannel.Result {
        override fun success(result: Any?) {}
        override fun error(errorCode: String, errorMessage: String?, errorDetails: Any?) {}
        override fun notImplemented() {}
    }
}
