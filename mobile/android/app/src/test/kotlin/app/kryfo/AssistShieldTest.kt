// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

// the app-wide block's steps: each told once per change, a refused one
// never stops the others, never throws and goes again on the next set
class AssistShieldTest {
    private val told = mutableListOf<String>()
    private val refuse = mutableSetOf<String>()

    private fun step(name: String): (Boolean) -> Unit = { on ->
        if (name in refuse) throw IllegalStateException("refused")
        told.add("$name=$on")
    }

    private fun shield() = AssistShield(listOf(step("capture"), step("tree"), step("a11y")))

    @Test
    fun aFreshWindowIsToldNothingUntilOn() {
        val a = shield()
        assertTrue(a.set(false))
        assertTrue(told.isEmpty())
        assertFalse(a.blocked)
    }

    @Test
    fun onAndOffReachEveryStepOnce() {
        val a = shield()
        assertTrue(a.set(true))
        assertTrue(a.set(true))
        assertTrue(a.blocked)
        assertTrue(a.set(false))
        assertEquals(
            listOf("capture=true", "tree=true", "a11y=true", "capture=false", "tree=false", "a11y=false"),
            told,
        )
    }

    @Test
    fun aRefusedStepLeavesTheOthersAndGoesAgain() {
        val a = shield()
        refuse.add("tree")
        assertFalse(a.set(true))
        assertTrue(a.blocked)
        assertEquals(listOf("capture=true", "a11y=true"), told)
        refuse.clear()
        assertTrue(a.set(true))
        assertEquals(listOf("capture=true", "a11y=true", "tree=true"), told)
    }

    @Test
    fun aRefusedStepNeverThrows() {
        val a = AssistShield(listOf({ _: Boolean -> throw LinkageError("odd rom") }))
        assertFalse(a.set(true))
        assertTrue(a.blocked)
    }

    @Test
    fun noStepsOnAnOldAndroid() {
        val a = AssistShield(emptyList())
        assertTrue(a.set(true))
        assertTrue(a.blocked)
    }
}
