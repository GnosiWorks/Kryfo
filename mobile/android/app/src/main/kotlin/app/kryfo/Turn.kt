// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import android.content.pm.ActivityInfo

// which way the screen may turn. a phone stays portrait whatever dart asks;
// a screen 600 dp or more across its short side (a tablet, an open fold)
// turns within the rotation lock. the same line as lib/orientation.dart
object Turn {
    const val TABLET_DP = 600

    fun tablet(smallestWidthDp: Int): Boolean = smallestWidthDp >= TABLET_DP

    // a new screen, before dart has said anything
    fun atStart(smallestWidthDp: Int): Int =
        if (tablet(smallestWidthDp)) ActivityInfo.SCREEN_ORIENTATION_FULL_USER
        else ActivityInfo.SCREEN_ORIENTATION_PORTRAIT

    // what android is told when [asked] comes in: a phone is held upright
    fun clamp(smallestWidthDp: Int, asked: Int): Int =
        if (tablet(smallestWidthDp)) asked
        else ActivityInfo.SCREEN_ORIENTATION_PORTRAIT
}
