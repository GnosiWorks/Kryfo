// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import io.flutter.embedding.engine.FlutterEngine

// what only the foss build carries: share kryfo offline's wi-fi and files
object FlavorPlugins {
    fun add(engine: FlutterEngine) {
        engine.plugins.add(ShareOffline())
    }
}
