// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import android.content.pm.ActivityInfo
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

// a phone starts upright, a tablet starts turning
class TurnTest {
    private val portrait = ActivityInfo.SCREEN_ORIENTATION_PORTRAIT
    private val full = ActivityInfo.SCREEN_ORIENTATION_FULL_USER

    @Test
    fun phoneStaysUpright() {
        for (sw in listOf(0, 320, 411, 599)) {
            assertFalse(Turn.tablet(sw))
            assertEquals(portrait, Turn.atStart(sw))
        }
    }

    @Test
    fun tabletTurns() {
        for (sw in listOf(600, 800, 1200)) {
            assertTrue(Turn.tablet(sw))
            assertEquals(full, Turn.atStart(sw))
        }
    }
}
