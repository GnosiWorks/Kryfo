// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import io.flutter.embedding.engine.plugins.FlutterPlugin

// the play build hands no app files out: no wi-fi, no server, no copies
class ShareOffline : FlutterPlugin {
    override fun onAttachedToEngine(b: FlutterPlugin.FlutterPluginBinding) {}
    override fun onDetachedFromEngine(b: FlutterPlugin.FlutterPluginBinding) {}
}
