// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

// the style the navigation bar is asked for on android 8 to 14. never
// androidx's auto: it keeps android's contrast scrim on under three
// buttons. light or dark turn the scrim off, so a phone that draws one shows
// the page under the buttons, as under the gesture handle (one ui 4 draws
// its own black bar either way). the icons follow the phone's night mode, as
// auto's do, until dart sets them by the app's theme. android 8 and 9 keep
// the app above the bar, which stays dark
enum class NavLook {
    DARK,
    LIGHT;

    companion object {
        fun of(sdk: Int, night: Boolean): NavLook =
            if (sdk < 29 || night) DARK else LIGHT
    }
}
