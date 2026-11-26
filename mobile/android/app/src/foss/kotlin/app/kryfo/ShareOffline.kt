// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import android.Manifest
import android.app.Activity
import android.content.ClipData
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageInfo
import android.content.pm.PackageManager
import android.net.ConnectivityManager
import android.net.NetworkCapabilities
import android.net.Uri
import android.net.wifi.WifiManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.storage.StorageManager
import android.provider.DocumentsContract
import android.provider.Settings
import android.system.Os
import android.view.WindowManager
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import androidx.core.content.FileProvider
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.PluginRegistry
import java.io.File
import java.net.Inet4Address
import java.net.NetworkInterface
import java.security.MessageDigest
import java.util.zip.ZipFile

// share kryfo offline, the phone's half: the app's own installed file and
// its signing cert, the small wi-fi (local-only hotspot on android 13 and
// later, the person's own hotspot before), the share sheet and saving to a
// usb stick or sd card. the server itself is the engine's
class ShareOffline : FlutterPlugin, ActivityAware, MethodChannel.MethodCallHandler,
    PluginRegistry.ActivityResultListener, PluginRegistry.RequestPermissionsResultListener {

    companion object {
        const val CHANNEL = "kryfo/share_offline"
        private const val REQ_NEARBY = 7401
        private const val REQ_TREE = 7402
        private const val REQ_SETTINGS = 7403
        private const val REQ_SHARE = 7404
        private const val REQ_DELETE = 7405
        // where the copy for the share sheet waits; one at a time
        const val SHARE_DIR = "share_apk"
        private const val APK_MIME = "application/vnd.android.package-archive"
        // android's own extras, hidden constants on older sdks
        private const val TETHER_CHANGED = "android.net.conn.TETHER_STATE_CHANGED"
        private const val EXTRA_TETHERED = "tetherArray"
        private const val EXTRA_LOCAL_ONLY = "localOnlyArray"
        private const val EXTRA_LOCAL_ONLY_NEW = "android.net.extra.ACTIVE_LOCAL_ONLY"
        private const val AP_CHANGED = "android.net.wifi.WIFI_AP_STATE_CHANGED"
        private const val EXTRA_AP_STATE = "wifi_state"
        private const val EXTRA_AP_IFACE = "wifi_ap_interface_name"
        private const val AP_ENABLED = 13
    }

    private var channel: MethodChannel? = null
    private var context: Context? = null
    private var activity: Activity? = null
    private var binding: ActivityPluginBinding? = null
    private val main = Handler(Looper.getMainLooper())

    private var reservation: WifiManager.LocalOnlyHotspotReservation? = null
    private var pendingPermission: MethodChannel.Result? = null
    private var pendingTree: MethodChannel.Result? = null
    private var copyThread: Thread? = null
    @Volatile private var copyCancelled = false

    override fun onAttachedToEngine(b: FlutterPlugin.FlutterPluginBinding) {
        context = b.applicationContext
        channel = MethodChannel(b.binaryMessenger, CHANNEL).also { it.setMethodCallHandler(this) }
    }

    override fun onDetachedFromEngine(b: FlutterPlugin.FlutterPluginBinding) {
        stopHotspot()
        channel?.setMethodCallHandler(null)
        channel = null
        context = null
    }

    override fun onAttachedToActivity(b: ActivityPluginBinding) {
        activity = b.activity
        binding = b
        b.addActivityResultListener(this)
        b.addRequestPermissionsResultListener(this)
    }

    override fun onDetachedFromActivityForConfigChanges() = onDetachedFromActivity()
    override fun onReattachedToActivityForConfigChanges(b: ActivityPluginBinding) = onAttachedToActivity(b)
    override fun onDetachedFromActivity() {
        binding?.removeActivityResultListener(this)
        binding?.removeRequestPermissionsResultListener(this)
        binding = null
        activity = null
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        val ctx = context ?: return result.error("gone", null, null)
        when (call.method) {
            "ownPackage" -> Thread { reply(result, ownPackage(ctx)) }.start()
            "sdk" -> result.success(Build.VERSION.SDK_INT)
            "canMakeWifi" -> result.success(Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU)
            "askNearby" -> askNearby(result)
            "startHotspot" -> startHotspot(ctx, result)
            "stopHotspot" -> { stopHotspot(); result.success(null) }
            "userHotspot" -> result.success(userHotspot(ctx))
            "openHotspotSettings" -> result.success(openHotspotSettings())
            "keepScreenOn" -> { keepScreenOn(call.arguments as? Boolean ?: false); result.success(null) }
            "shareApk" -> shareApk(ctx, call.argument<String>("path"), call.argument<String>("name"), result)
            "pickFolder" -> pickFolder(result)
            "saveToFolder" -> saveToFolder(ctx, call, result)
            "cancelSave" -> { copyCancelled = true; result.success(null) }
            "uninstallSelf" -> result.success(uninstallSelf(ctx))
            else -> result.notImplemented()
        }
    }

    private fun reply(result: MethodChannel.Result, value: Any?) = main.post { result.success(value) }

    // ---- the app's own file

    private fun certOf(info: PackageInfo?): String? {
        if (info == null) return null
        val sig = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            val s = info.signingInfo ?: return null
            // one signer: kryfo has never rotated its key
            if (s.hasMultipleSigners()) return null
            s.signingCertificateHistory?.lastOrNull()
        } else {
            @Suppress("DEPRECATION")
            info.signatures?.singleOrNull()
        } ?: return null
        return MessageDigest.getInstance("SHA-256").digest(sig.toByteArray()).joinToString("") { "%02x".format(it) }
    }

    @Suppress("DEPRECATION")
    private fun signFlag(): Int =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) PackageManager.GET_SIGNING_CERTIFICATES
        else PackageManager.GET_SIGNATURES

    // what the installed file is: its path, size, the abis inside, its
    // signer as installed and as read back from the file itself. dart decides
    // whether it may be shared; nothing here takes a path from dart
    private fun ownPackage(ctx: Context): Map<String, Any?> {
        val pm = ctx.packageManager
        val app = ctx.applicationInfo
        val path = app.sourceDir
        val out = HashMap<String, Any?>()
        out["package"] = ctx.packageName
        out["path"] = path
        out["splits"] = !(app.splitSourceDirs.isNullOrEmpty())
        try {
            val installed = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                pm.getPackageInfo(ctx.packageName, PackageManager.PackageInfoFlags.of(signFlag().toLong()))
            } else {
                @Suppress("DEPRECATION")
                pm.getPackageInfo(ctx.packageName, signFlag())
            }
            out["version"] = installed.versionName
            out["cert"] = certOf(installed)
            // android checks the v2/v3 signature again as it reads the file
            val archive = pm.getPackageArchiveInfo(path, signFlag())
            out["fileCert"] = certOf(archive)
            out["filePackage"] = archive?.packageName
            out["fileVersion"] = archive?.versionName
        } catch (e: Exception) {
            // unread: dart finds no cert and offers nothing
        }
        val f = File(path)
        out["size"] = f.length()
        val abis = mutableListOf<String>()
        try {
            ZipFile(f).use { z ->
                val seen = HashSet<String>()
                val en = z.entries()
                while (en.hasMoreElements()) {
                    val n = en.nextElement().name
                    if (n.startsWith("lib/")) {
                        val abi = n.substringAfter("lib/").substringBefore('/')
                        if (abi.isNotEmpty() && seen.add(abi)) abis.add(abi)
                    }
                }
            }
        } catch (e: Exception) {
            // unread: dart offers the file as one for this phone's kind only
        }
        out["abis"] = abis
        out["deviceAbis"] = Build.SUPPORTED_ABIS.toList()
        return out
    }

    // ---- the small wi-fi

    private fun askNearby(result: MethodChannel.Result) {
        val a = activity ?: return result.success(false)
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) return result.success(false)
        if (ContextCompat.checkSelfPermission(a, Manifest.permission.NEARBY_WIFI_DEVICES) ==
            PackageManager.PERMISSION_GRANTED) return result.success(true)
        pendingPermission?.success(false)
        pendingPermission = result
        ActivityCompat.requestPermissions(a, arrayOf(Manifest.permission.NEARBY_WIFI_DEVICES), REQ_NEARBY)
    }

    override fun onRequestPermissionsResult(code: Int, perms: Array<out String>, grants: IntArray): Boolean {
        if (code != REQ_NEARBY) return false
        val r = pendingPermission ?: return true
        pendingPermission = null
        r.success(grants.isNotEmpty() && grants[0] == PackageManager.PERMISSION_GRANTED)
        return true
    }

    private fun ipv4s(): Map<String, String> {
        val out = HashMap<String, String>()
        try {
            for (ni in NetworkInterface.getNetworkInterfaces() ?: return out) {
                if (!ni.isUp || ni.isLoopback) continue
                for (a in ni.inetAddresses) {
                    if (a is Inet4Address && a.isSiteLocalAddress) out[ni.name] = a.hostAddress ?: continue
                }
            }
        } catch (e: Exception) {
        }
        return out
    }

    private fun onWifi(ctx: Context): Boolean {
        val cm = ctx.getSystemService(ConnectivityManager::class.java) ?: return false
        val caps = cm.getNetworkCapabilities(cm.activeNetwork) ?: return false
        return caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI)
    }

    // the interfaces android says it shares on: local-only, or tethered
    private fun sharedIfaces(ctx: Context, vararg keys: String): List<String> {
        val i = try {
            ContextCompat.registerReceiver(ctx, null, IntentFilter(TETHER_CHANGED), ContextCompat.RECEIVER_EXPORTED)
        } catch (e: Exception) {
            null
        } ?: return emptyList()
        return keys.flatMap { i.getStringArrayListExtra(it) ?: emptyList() }
    }

    // interfaces the phone itself goes out on (its wi-fi, mobile data, a
    // vpn): a share never binds there
    @Suppress("DEPRECATION")
    private fun outbound(ctx: Context): Set<String> {
        val cm = ctx.getSystemService(ConnectivityManager::class.java) ?: return emptySet()
        return try {
            cm.allNetworks.mapNotNull { cm.getLinkProperties(it)?.interfaceName }.toSet()
        } catch (e: Exception) {
            emptySet()
        }
    }

    private fun startHotspot(ctx: Context, result: MethodChannel.Result) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) return result.success(mapOf("error" to "old"))
        if (ContextCompat.checkSelfPermission(ctx, Manifest.permission.NEARBY_WIFI_DEVICES) !=
            PackageManager.PERMISSION_GRANTED) return result.success(mapOf("error" to "permission"))
        stopHotspot()
        val wm = ctx.getSystemService(WifiManager::class.java) ?: return result.success(mapOf("error" to "refused"))
        val before = ipv4s()
        val wasOnWifi = onWifi(ctx)
        var answered = false
        fun answer(v: Map<String, Any?>) {
            if (answered) return
            answered = true
            result.success(v)
        }
        try {
            wm.startLocalOnlyHotspot(object : WifiManager.LocalOnlyHotspotCallback() {
                override fun onStarted(r: WifiManager.LocalOnlyHotspotReservation) {
                    reservation = r
                    val conf = r.softApConfiguration
                    val ssid = conf.wifiSsid?.toString()?.removeSurrounding("\"") ?: ""
                    val pass = conf.passphrase ?: ""
                    val sae = conf.securityType == android.net.wifi.SoftApConfiguration.SECURITY_TYPE_WPA3_SAE
                    // an open wi-fi would hand the page to anyone in range: never share on one
                    if (conf.securityType == android.net.wifi.SoftApConfiguration.SECURITY_TYPE_OPEN || pass.isEmpty()) {
                        stopHotspot()
                        answer(mapOf("error" to "open"))
                        return
                    }
                    // the address shows up a moment after the start
                    findIp(ctx, before, 0) { ip ->
                        if (ip == null) {
                            stopHotspot()
                            answer(mapOf("error" to "noip"))
                        } else {
                            answer(mapOf("ssid" to ssid, "pass" to pass, "sae" to sae, "ip" to ip,
                                "leftWifi" to (wasOnWifi && !onWifi(ctx))))
                        }
                    }
                }

                override fun onStopped() {
                    reservation = null
                    channel?.invokeMethod("hotspotStopped", null)
                }

                override fun onFailed(reason: Int) {
                    reservation = null
                    answer(mapOf("error" to "refused", "reason" to reason))
                }
            }, main)
        } catch (e: Exception) {
            answer(mapOf("error" to "refused"))
        }
    }

    private fun findIp(ctx: Context, before: Map<String, String>, tries: Int, done: (String?) -> Unit) {
        val named = sharedIfaces(ctx, EXTRA_LOCAL_ONLY_NEW, EXTRA_LOCAL_ONLY)
        val now = ipv4s()
        val out = outbound(ctx)
        val ip = named.firstNotNullOfOrNull { now[it] }
            ?: now.entries.firstOrNull { (n, a) -> before[n] != a && n !in out }?.value
        if (ip != null || tries >= 25) return done(ip)
        main.postDelayed({ findIp(ctx, before, tries + 1, done) }, 200)
    }

    private fun stopHotspot() {
        try {
            reservation?.close()
        } catch (e: Exception) {
        }
        reservation = null
    }

    // the person's own hotspot (android 12 and older, or no small wi-fi):
    // its address once it's on, read without a location permission
    private fun userHotspot(ctx: Context): String? {
        val out = outbound(ctx)
        val now = ipv4s().filterKeys { it !in out }
        val tethered = sharedIfaces(ctx, EXTRA_TETHERED)
        tethered.firstNotNullOfOrNull { now[it] }?.let { return it }
        val ap = try {
            ContextCompat.registerReceiver(ctx, null, IntentFilter(AP_CHANGED), ContextCompat.RECEIVER_EXPORTED)
        } catch (e: Exception) {
            null
        }
        if (ap != null && ap.getIntExtra(EXTRA_AP_STATE, 0) == AP_ENABLED) {
            ap.getStringExtra(EXTRA_AP_IFACE)?.let { n -> now[n]?.let { return it } }
            // no name in the broadcast: the access point's usual names
            now.entries.firstOrNull { (n, _) ->
                n.startsWith("ap") || n.startsWith("swlan") || n.startsWith("softap")
            }?.let { return it.value }
        }
        return null
    }

    private fun openHotspotSettings(): Boolean {
        val a = activity ?: return false
        // the tethering page where android has one, wireless settings else
        for (i in listOf(
            Intent().setClassName("com.android.settings", "com.android.settings.TetherSettings"),
            Intent(Settings.ACTION_WIRELESS_SETTINGS),
            Intent(Settings.ACTION_SETTINGS),
        )) {
            try {
                a.startActivityForResult(i, REQ_SETTINGS)
                return true
            } catch (e: Exception) {
            }
        }
        return false
    }

    private fun keepScreenOn(on: Boolean) {
        val a = activity ?: return
        a.runOnUiThread {
            if (on) a.window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
            else a.window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        }
    }

    // ---- the share sheet

    // the files this app may hand out, whatever dart passed: its own installed
    // file, or the other one it got from the release (share_fetch.dart), kept
    // in its own folder under the engine's name for it
    private fun handable(ctx: Context, path: String?): File? {
        if (path == null) return null
        if (path == ctx.applicationInfo.sourceDir) return File(path)
        return try {
            val f = File(path).canonicalFile
            val root = File(ctx.filesDir, "share-pkgs").canonicalFile
            val ok = f.parentFile?.parentFile == root &&
                Regex("^Kryfo-[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}-(arm64|arm32)\\.apk$").matches(f.name) &&
                f.isFile
            if (ok) f else null
        } catch (e: Exception) {
            null
        }
    }

    private fun shareApk(ctx: Context, path: String?, name: String?, result: MethodChannel.Result) {
        val a = activity ?: return result.success(false)
        val src = handable(ctx, path)
        if (src == null || name == null) return result.success(false)
        val safe = name.filter { it.isLetterOrDigit() || it == '.' || it == '-' }
        if (!safe.endsWith(".apk")) return result.success(false)
        Thread {
            val ok = try {
                val dir = File(ctx.cacheDir, SHARE_DIR)
                dir.deleteRecursively()
                dir.mkdirs()
                val out = File(dir, safe)
                src.inputStream().use { i -> out.outputStream().use { o -> i.copyTo(o, 1 shl 16) } }
                val uri = FileProvider.getUriForFile(ctx, ctx.packageName + ".open", out)
                val send = Intent(Intent.ACTION_SEND).apply {
                    type = APK_MIME
                    putExtra(Intent.EXTRA_STREAM, uri)
                    clipData = ClipData.newRawUri(safe, uri)
                    addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                }
                main.post {
                    try {
                        a.startActivityForResult(Intent.createChooser(send, null), REQ_SHARE)
                    } catch (e: Exception) {
                    }
                }
                true
            } catch (e: Exception) {
                false
            }
            reply(result, ok)
        }.start()
    }

    // ---- a usb stick or sd card

    private fun pickFolder(result: MethodChannel.Result) {
        val a = activity ?: return result.success(null)
        pendingTree?.success(null)
        pendingTree = result
        try {
            a.startActivityForResult(Intent(Intent.ACTION_OPEN_DOCUMENT_TREE), REQ_TREE)
        } catch (e: Exception) {
            pendingTree = null
            result.success(null)
        }
    }

    override fun onActivityResult(code: Int, res: Int, data: Intent?): Boolean {
        when (code) {
            REQ_TREE -> {
                val r = pendingTree ?: return true
                pendingTree = null
                val uri = data?.data
                if (res != Activity.RESULT_OK || uri == null) r.success(null)
                else r.success(mapOf("uri" to uri.toString(), "label" to volumeLabel(uri)))
                return true
            }
            REQ_SETTINGS -> {
                channel?.invokeMethod("settingsBack", null)
                return true
            }
            REQ_SHARE, REQ_DELETE -> return true
        }
        return false
    }

    // what the picked place is called: "SanDisk", "SD card"
    private fun volumeLabel(tree: Uri): String? {
        val ctx = context ?: return null
        return try {
            val docId = DocumentsContract.getTreeDocumentId(tree)
            val root = docId.substringBefore(':')
            val sm = ctx.getSystemService(StorageManager::class.java)
            val vol = sm.storageVolumes.firstOrNull { v ->
                if (root == "primary") v.isPrimary else v.uuid.equals(root, ignoreCase = true)
            }
            vol?.getDescription(ctx)
        } catch (e: Exception) {
            null
        }
    }

    // copies the app file and the note into the picked folder, with the
    // progress told to dart. not enough room: nothing is left behind
    private fun saveToFolder(ctx: Context, call: MethodCall, result: MethodChannel.Result) {
        val tree = call.argument<String>("uri")?.let { Uri.parse(it) } ?: return result.success(mapOf("error" to "bad"))
        val name = call.argument<String>("name") ?: return result.success(mapOf("error" to "bad"))
        val note = call.argument<String>("note") ?: ""
        val noteName = call.argument<String>("noteName") ?: "README-CHECK.txt"
        // the own file unless dart names the other one it may hand out
        val asked = call.argument<String>("path")
        val src = if (asked == null) File(ctx.applicationInfo.sourceDir)
        else handable(ctx, asked) ?: return result.success(mapOf("error" to "bad"))
        copyCancelled = false
        copyThread = Thread {
            val cr = ctx.contentResolver
            var made: Uri? = null
            var noteDoc: Uri? = null
            val outcome: Map<String, Any?> = try {
                val parent = DocumentsContract.buildDocumentUriUsingTree(tree, DocumentsContract.getTreeDocumentId(tree))
                made = DocumentsContract.createDocument(cr, parent, APK_MIME, name)
                    ?: throw IllegalStateException("no document")
                val total = src.length()
                val free = cr.openFileDescriptor(made, "w")?.use { pfd ->
                    val st = Os.fstatvfs(pfd.fileDescriptor)
                    st.f_bavail * st.f_frsize
                } ?: -1L
                if (free in 0 until total + 64 * 1024) {
                    DocumentsContract.deleteDocument(cr, made)
                    made = null
                    mapOf("error" to "space", "free" to free, "need" to total)
                } else {
                    val md = MessageDigest.getInstance("SHA-256")
                    cr.openOutputStream(made, "w")!!.use { o ->
                        src.inputStream().use { i ->
                            val buf = ByteArray(1 shl 16)
                            var done = 0L
                            var told = -1
                            while (true) {
                                if (copyCancelled) throw InterruptedException()
                                val n = i.read(buf)
                                if (n < 0) break
                                o.write(buf, 0, n)
                                md.update(buf, 0, n)
                                done += n
                                val pct = (done * 100 / total).toInt()
                                if (pct != told) {
                                    told = pct
                                    main.post { channel?.invokeMethod("saveProgress", pct) }
                                }
                            }
                        }
                    }
                    // the note names the file's own sha-256, read as it was written.
                    // no note asked for: the sum goes back for the next one
                    val sum = md.digest().joinToString("") { "%02x".format(it) }
                    if (note.isNotEmpty()) {
                        noteDoc = DocumentsContract.createDocument(cr, parent, "text/plain", noteName)
                        val text = note.replace("{sha256}", sum)
                        noteDoc?.let { d -> cr.openOutputStream(d, "w")?.use { it.write(text.toByteArray()) } }
                    }
                    mapOf("ok" to true, "sum" to sum)
                }
            } catch (e: Exception) {
                // a half file on the stick would only puzzle whoever finds it
                for (d in listOf(made, noteDoc)) {
                    try {
                        if (d != null) DocumentsContract.deleteDocument(cr, d)
                    } catch (x: Exception) {
                    }
                }
                mapOf("error" to if (copyCancelled) "cancelled" else "failed")
            }
            reply(result, outcome)
        }.also { it.start() }
    }

    // android's own page for this app, where uninstall is one tap: deleting
    // straight away would need another permission
    private fun uninstallSelf(ctx: Context): Boolean {
        val a = activity ?: return false
        return try {
            a.startActivityForResult(
                Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:" + ctx.packageName)),
                REQ_DELETE,
            )
            true
        } catch (e: Exception) {
            false
        }
    }
}
