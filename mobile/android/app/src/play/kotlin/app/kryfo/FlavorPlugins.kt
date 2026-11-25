// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import io.flutter.embedding.engine.FlutterEngine

// the play build hands no app files out: no wi-fi, no server, no copies,
// and no share code at all (repro/check-play-bundle.sh)
object FlavorPlugins {
    @Suppress("UNUSED_PARAMETER")
    fun add(engine: FlutterEngine) {}
}
