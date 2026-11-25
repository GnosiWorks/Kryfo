// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import org.junit.Assert.assertEquals
import org.junit.Test

class NavLookTest {
    @Test
    fun oldPhonesKeepADarkBar() {
        for (sdk in 26..28) {
            assertEquals(NavLook.DARK, NavLook.of(sdk, night = false))
            assertEquals(NavLook.DARK, NavLook.of(sdk, night = true))
        }
    }

    @Test
    fun tenToFourteenFollowNightMode() {
        for (sdk in 29..34) {
            assertEquals(NavLook.LIGHT, NavLook.of(sdk, night = false))
            assertEquals(NavLook.DARK, NavLook.of(sdk, night = true))
        }
    }
}
