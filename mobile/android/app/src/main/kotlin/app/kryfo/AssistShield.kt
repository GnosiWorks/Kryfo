// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

// what assistants may read of the window while the app-wide block is on.
// the secure flag already keeps the assist screenshot black and the view
// tree out of the assist data (WindowShield); these steps empty what the
// flag leaves: the content capture tree, the autofill structure, the
// assist bundle and content, and the accessibility tree for services that
// are not accessibility tools.
// each step goes on its own and never throws: a step refused is tried
// again on the next set, and set says false
internal class AssistShield(private val steps: List<(blocked: Boolean) -> Unit>) {
    var blocked = false
        private set

    // a fresh window blocks nothing. null: refused, so unknown
    private val sent = Array<Boolean?>(steps.size) { false }

    // true when every step is as asked
    fun set(on: Boolean): Boolean {
        blocked = on
        return push()
    }

    private fun push(): Boolean {
        var ok = true
        for ((i, step) in steps.withIndex()) {
            if (sent[i] == blocked) continue
            sent[i] = try {
                step(blocked)
                blocked
            } catch (_: Throwable) {
                ok = false
                null
            }
        }
        return ok
    }
}
