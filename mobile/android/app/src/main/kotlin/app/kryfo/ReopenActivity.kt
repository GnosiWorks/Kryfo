package app.kryfo

import android.app.Activity
import android.app.Application
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.os.Process
import java.io.File

// the name of the process this runs in, "" when it cannot be read
fun currentProcessName(): String =
    if (Build.VERSION.SDK_INT >= 28) {
        Application.getProcessName()
    } else {
        try {
            File("/proc/self/cmdline").readText().substringBefore('\u0000')
        } catch (e: Exception) {
            ""
        }
    }

// the app's first screen again, in a new process. this screen runs in a
// process of its own, so it outlives the one it ends: the app's process is
// killed, its first screen started in a fresh one, and this process goes too
class ReopenActivity : Activity() {
    companion object {
        private const val PID = "pid"
        private const val PROCESS = ":reopen"

        // from the app's screen while it is in front, or from the process
        // itself when the screen's channel is gone: android lets an app in
        // front start a screen either way
        fun start(from: Context) {
            val me = Process.myPid()
            try {
                from.startActivity(
                    Intent(from, ReopenActivity::class.java)
                        .putExtra(PID, me)
                        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                )
            } catch (e: Exception) {
                Process.killProcess(me)
            }
            // closed even if the new process never comes up
            Handler(Looper.getMainLooper()).postDelayed({ Process.killProcess(me) }, 3000)
        }

        // the application skips its own start in this process
        fun inOwnProcess(): Boolean = currentProcessName().endsWith(PROCESS)
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val pid = intent.getIntExtra(PID, -1)
        if (pid > 0 && pid != Process.myPid()) Process.killProcess(pid)
        // a launch into a process that is still dying fails over to a new one.
        // through the launcher entry that is on now, a just-switched one too
        try {
            startActivity(Intent.makeRestartActivityTask(AppIcon.entry(this)))
        } catch (e: Exception) {
            try {
                startActivity(
                    Intent.makeRestartActivityTask(ComponentName(this, KryfoActivity::class.java))
                )
            } catch (e: Exception) {
            }
        }
        finish()
        Runtime.getRuntime().exit(0)
    }
}
