// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import java.io.File

// debug builds only: the video shrink run from adb on a real phone's
// files, without the app (app_process -cp <apk> app.kryfo.ShrinkCli in out)
object ShrinkCli {
    @JvmStatic
    fun main(args: Array<String>) {
        val edge = args.getOrNull(2)?.toInt() ?: 720
        val rate = args.getOrNull(3)?.toInt() ?: 1_100_000
        val t = System.currentTimeMillis()
        val r = VideoShrink().shrinkFile(File(args[0]), File(args[1]), edge, rate)
        println("$r ${System.currentTimeMillis() - t} ms ${File(args[1]).length()} bytes")
    }
}
