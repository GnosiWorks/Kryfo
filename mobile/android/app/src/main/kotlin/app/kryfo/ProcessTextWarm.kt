// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.systemchannels.ProcessTextChannel
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.text.ProcessTextPlugin
import java.util.Collections
import java.util.WeakHashMap

// the text menu's "translate" and friends come from the package manager. flutter asks
// for them on the main thread the first time a text field is built, which is also the
// thread that draws: half a second frozen on the first chat open. the list is read
// once in the background as the app starts; a field built before it is in gets none
class ProcessTextWarm(
    private val src: Source,
    run: (Runnable) -> Unit,
) : ProcessTextChannel.ProcessTextMethodHandler {
    interface Source {
        fun queryTextActions(): Map<String, String>
        fun processTextAction(id: String, text: String, readOnly: Boolean, result: MethodChannel.Result)
    }

    // read once, labels included: the plugin loads every label again on each ask
    @Volatile private var actions: Map<String, String>? = null

    init {
        run(Runnable {
            try {
                actions = src.queryTextActions()
            } catch (_: Throwable) {
                // no list: the menu goes without those entries
            }
        })
    }

    // never the plugin on the caller's thread
    override fun queryTextActions(): Map<String, String> = actions ?: emptyMap()

    override fun processTextAction(id: String, text: String, readOnly: Boolean, result: MethodChannel.Result) =
        src.processTextAction(id, text, readOnly, result)

    companion object {
        // in front of the engine's own plugin, which still opens the picked app
        private val installed = Collections.newSetFromMap(WeakHashMap<FlutterEngine, Boolean>())

        fun install(engine: FlutterEngine) {
            if (!installed.add(engine)) return
            val plugin = engine.plugins.get(ProcessTextPlugin::class.java) as? ProcessTextPlugin ?: return
            val src = object : Source {
                override fun queryTextActions(): Map<String, String> = plugin.queryTextActions()
                override fun processTextAction(id: String, text: String, readOnly: Boolean, result: MethodChannel.Result) =
                    plugin.processTextAction(id, text, readOnly, result)
            }
            engine.processTextChannel.setMethodHandler(
                ProcessTextWarm(src) { Thread(it, "kryfo-processtext").start() }
            )
        }
    }
}
