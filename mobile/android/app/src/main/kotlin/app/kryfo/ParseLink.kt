// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.ServiceConnection
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.Parcel
import android.os.RemoteException

// the app's end of the parse process: bound on the first call, let go at
// the lock and when idle (android then kills an isolated process, and what
// it read goes with it). a call that takes too long lets it go as well.
// calls come from one worker thread, never the main one
open class ParseLink(private val app: Context) {
    // the process went away under a call nobody ended on purpose
    open class Died : Exception()

    // it went because a call ran past its time
    class TimedOut : Died()

    // the process was let go on purpose (the lock) while a call ran
    class LetGo : Exception()

    private val main = Handler(Looper.getMainLooper())
    private val gate = Object()
    private var conn: ServiceConnection? = null
    private var binder: IBinder? = null
    private var binding = false

    // one per process bound: a document opened under an older one is gone
    @Volatile
    var gen = 0
        private set

    // the generation let go on purpose, so its caller hears LetGo, not Died
    @Volatile
    private var purposely = -1

    // the generation cut off by the watchdog
    @Volatile
    private var late = -1

    protected open fun bind(c: ServiceConnection): Boolean =
        app.bindService(Intent(app, ParseService::class.java), c, Context.BIND_AUTO_CREATE)

    protected open fun unbind(c: ServiceConnection) {
        try {
            app.unbindService(c)
        } catch (_: Exception) {
            // not bound any more
        }
    }

    // the parse process, started if need be. null when android will not
    // start it in time
    private fun bound(): IBinder? {
        // gone while nothing ran in it (android took it for the memory) and
        // the app has not heard yet: a fresh one, and no file is blamed
        if (synchronized(gate) { binder?.isBinderAlive == false }) drop()
        synchronized(gate) {
            binder?.let { return it }
            if (conn == null) {
                val c = object : ServiceConnection {
                    override fun onServiceConnected(name: ComponentName?, service: IBinder?) {
                        synchronized(gate) {
                            if (conn !== this) return
                            binder = service
                            binding = false
                            gen++
                            gate.notifyAll()
                        }
                    }

                    // the process died: the next call starts a fresh one
                    override fun onServiceDisconnected(name: ComponentName?) = lost(this)
                    override fun onBindingDied(name: ComponentName?) = lost(this)
                    override fun onNullBinding(name: ComponentName?) = lost(this)
                }
                conn = c
                binding = true
                val ok = try {
                    bind(c)
                } catch (e: Exception) {
                    false
                }
                if (!ok) {
                    conn = null
                    binding = false
                    unbind(c)
                    return null
                }
            }
            val until = System.currentTimeMillis() + 10_000
            while (binder == null && binding && conn != null) {
                val left = until - System.currentTimeMillis()
                if (left <= 0) break
                gate.wait(left)
            }
            binder?.let { return it }
        }
        // it never came up: the next call asks afresh
        drop()
        return null
    }

    // the generation of the parse process that is up, started if need be
    fun ready(): Int? = if (bound() != null) gen else null

    // whether one is up now, without starting one
    fun up(): Boolean = synchronized(gate) { binder != null }

    private fun lost(c: ServiceConnection) {
        synchronized(gate) {
            if (conn !== c) return
            conn = null
            binder = null
            binding = false
            gate.notifyAll()
        }
        unbind(c)
    }

    // lets the parse process go. a call running in it ends with LetGo
    fun letGo() {
        purposely = gen
        drop()
    }

    private fun drop() {
        val c: ServiceConnection?
        synchronized(gate) {
            c = conn
            conn = null
            binder = null
            binding = false
            gate.notifyAll()
        }
        if (c != null) unbind(c)
    }

    // one call. [fill] writes the question, [read] takes the answer and
    // whatever follows it (a pipe), all inside [ms]: past it the process is
    // let go and the call ends with TimedOut, a Died. null when no process came up
    fun <T> call(code: Int, ms: Long, fill: (Parcel) -> Unit, read: (Parcel) -> T): T? {
        val b = bound() ?: return null
        val mine = gen
        val cut = Runnable {
            late = mine
            drop()
        }
        val data = Parcel.obtain()
        val reply = Parcel.obtain()
        main.postDelayed(cut, ms)
        try {
            fill(data)
            if (!b.transact(code, data, reply, 0)) throw RemoteException()
            return read(reply)
        } catch (e: RemoteException) {
            throw ended(mine)
        } catch (e: java.io.IOException) {
            // the pipe ended early
            throw ended(mine)
        } finally {
            main.removeCallbacks(cut)
            data.recycle()
            reply.recycle()
        }
    }

    // why a call broke: let go on purpose, or the process died or hung
    private fun ended(mine: Int): Exception {
        if (purposely == mine) return LetGo()
        // nothing of a dead process is used again
        drop()
        return if (late == mine) TimedOut() else Died()
    }
}
