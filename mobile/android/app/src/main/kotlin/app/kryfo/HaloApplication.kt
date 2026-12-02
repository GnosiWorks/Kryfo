package app.kryfo

import android.app.Application
import android.content.pm.ApplicationInfo
import android.os.Build
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.plugin.common.MethodChannel

// one flutter engine for the life of the process, not the life of a screen,
// so tor and the poll timer keep running while the app is in the background.
// open for the play build, which adds google push (src/play)
open class HaloApplication : Application() {
    companion object {
        const val ENGINE_ID = "halo_engine"
    }

    override fun onCreate() {
        super.onCreate()
        DebugLog.on = applicationInfo.flags and ApplicationInfo.FLAG_DEBUGGABLE != 0
        // the reopen screen's process runs nothing of the app, and the
        // parse process must not: no flutter, no engine, no keys there
        if (ParseService.inOwnProcess()) return
        if (ReopenActivity.inOwnProcess()) return
        val engine = FlutterEngine(this)
        engine.dartExecutor.executeDartEntrypoint(
            DartExecutor.DartEntrypoint.createDefault()
        )
        FlutterEngineCache.getInstance().put(ENGINE_ID, engine)
        ProcessTextWarm.install(engine)
        // here, not on a screen: a process the service started has none
        MethodChannel(engine.dartExecutor.binaryMessenger, "halo/restart")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "clock" -> result.success(QuietRestart.clock(this))
                    "arm" -> result.success(QuietRestart.arm(this))
                    "end" -> result.success(QuietRestart.end())
                    // "Restart Kryfo" when the screen's channel did not take
                    // it: a new process all the same
                    "reopen" -> {
                        result.success(null)
                        ReopenActivity.start(this)
                    }
                    else -> result.notImplemented()
                }
            }
        // which icon the home screen shows, for a plain notification's glyph
        // in a process with no screen too
        MethodChannel(engine.dartExecutor.binaryMessenger, "kryfo/app_icon")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    // with the launcher's label in the phone's language, which
                    // the app switcher's title takes. null when unread: the app
                    // keeps the plain look and asks again
                    "get" -> result.success(
                        try {
                            AppIcon.describe(this)
                        } catch (e: Exception) {
                            null
                        }
                    )
                    else -> result.notImplemented()
                }
            }
        // the phone's android, for the window rules: boot reads it before a
        // screen is there, and in a process with none
        MethodChannel(engine.dartExecutor.binaryMessenger, "kryfo/phone")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "sdk" -> result.success(Build.VERSION.SDK_INT)
                    else -> result.notImplemented()
                }
            }
        // chats in the share menu: here, so the lock clears them in a process
        // with no screen too
        MethodChannel(engine.dartExecutor.binaryMessenger, ShareTargets.CHANNEL)
            .setMethodCallHandler { call, result -> ShareTargets.handle(this, call, result) }
        // the helper app mode, here so a process with no screen answers too
        MethodChannel(engine.dartExecutor.binaryMessenger, HelperPush.CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "helperApps" -> result.success(HelperPush.distributors(this))
                    "helperChosen" -> result.success(HelperPush.distributor(this))
                    "helperEndpoints" -> result.success(HelperPush.endpoints(this))
                    "helperKnocked" -> result.success(HelperPush.knockedOnes(this))
                    "helperRegister" -> {
                        val pkg = call.argument<String>("package")
                        val instance = call.argument<String>("instance")
                        val label = call.argument<String>("label")
                        result.success(
                            if (pkg == null || instance.isNullOrEmpty()) false
                            else HelperPush.register(this, pkg, instance, label)
                        )
                    }
                    "helperUnregisterOne" -> {
                        val instance = call.argument<String>("instance")
                        if (!instance.isNullOrEmpty()) HelperPush.unregister(this, instance)
                        result.success(true)
                    }
                    "helperKnockAgain" -> {
                        JobSetup.scheduleKnockLater(this, 10_000L)
                        result.success(true)
                    }
                    "helperUnregister" -> {
                        HelperPush.unregisterAll(this)
                        result.success(true)
                    }
                    else -> result.notImplemented()
                }
            }
        // on the engine of the process, so a check-in without a screen hears it too
        NetWatch.start(this, engine)
        FileTransfers.start(this, engine)
        Tilt.start(this, engine)
        JobSetup.schedule(this)
        // a file handed to another app to open is a copy in cache/open/,
        // one shared a copy in cache/share_plus/. the app it went to may
        // still be reading it after this process was restarted, so one is
        // shredded only once past the grace, as on resume
        Thread {
            if (Shred.handed(cacheDir)) JobSetup.scheduleCopySweep(this)
            Shred.dropBackups(cacheDir, false)
            ToolsBridge.sweep(cacheDir, true)
        }.start()
    }
}
