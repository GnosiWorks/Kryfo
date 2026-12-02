// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import android.graphics.SurfaceTexture
import android.media.MediaCodec
import android.media.MediaCodecInfo
import android.media.MediaExtractor
import android.media.MediaFormat
import android.media.MediaMuxer
import android.opengl.EGL14
import android.opengl.EGLConfig
import android.opengl.EGLContext
import android.opengl.EGLDisplay
import android.opengl.EGLExt
import android.opengl.EGLSurface
import android.opengl.GLES11Ext
import android.opengl.GLES20
import android.os.Build
import android.os.Handler
import android.os.HandlerThread
import android.os.Looper
import android.view.Surface
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.nio.FloatBuffer

// a video made smaller on the phone: android's own decoder and encoder,
// drawn through gl at the new size, no library to vendor and trust, no
// network. the muxer is handed the tracks' samples and nothing else, so
// nothing of the original's metadata (place, time taken, the phone, xmp)
// can reach the file: the container is written new. sound that is aac is
// carried as it is; a video whose sound is anything else is not shrunk
class VideoShrink {
    private val main by lazy { Handler(Looper.getMainLooper()) }

    @Volatile private var cancelled = false
    @Volatile private var done = 0.0
    @Volatile private var running = false

    fun handle(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "shrink" -> {
                if (running) {
                    result.success("error: busy")
                    return
                }
                val input = call.argument<String>("in")
                val output = call.argument<String>("out")
                if (input == null || output == null) {
                    result.success("error: args")
                    return
                }
                val edge = call.argument<Int>("edge") ?: 720
                val bitrate = call.argument<Int>("bitrate") ?: 1_100_000
                running = true
                cancelled = false
                done = 0.0
                Thread({
                    val r = shrinkFile(File(input), File(output), edge, bitrate)
                    running = false
                    main.post { result.success(r) }
                }, "kryfo-shrink").start()
            }
            "progress" -> result.success(done)
            "cancel" -> {
                cancelled = true
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    private class Cancelled : Exception()

    /** 'ok' or 'error: <why>'; the output goes on any error */
    fun shrinkFile(input: File, output: File, edge: Int, bitrate: Int): String = try {
        shrink(input, output, edge, bitrate)
    } catch (e: Throwable) {
        output.delete()
        "error: ${e.javaClass.simpleName} ${e.message ?: ""}".trim()
    }

    // 'ok' or 'error: <why>'
    private fun shrink(input: File, output: File, edge: Int, bitrate: Int): String {
        val probe = MediaExtractor()
        probe.setDataSource(input.path)
        var vIdx = -1
        var aIdx = -1
        for (i in 0 until probe.trackCount) {
            val mime = probe.getTrackFormat(i).getString(MediaFormat.KEY_MIME) ?: continue
            if (vIdx < 0 && mime.startsWith("video/")) vIdx = i
            if (aIdx < 0 && mime.startsWith("audio/")) aIdx = i
        }
        if (vIdx < 0) {
            probe.release()
            return "error: no video"
        }
        val vIn = probe.getTrackFormat(vIdx)
        val aIn = if (aIdx >= 0) probe.getTrackFormat(aIdx) else null
        probe.release()
        if (aIn != null && aIn.getString(MediaFormat.KEY_MIME) != MediaFormat.MIMETYPE_AUDIO_AAC) {
            return "error: sound"
        }
        val w = vIn.getInteger(MediaFormat.KEY_WIDTH)
        val h = vIn.getInteger(MediaFormat.KEY_HEIGHT)
        val rotation = if (vIn.containsKey(MediaFormat.KEY_ROTATION)) vIn.getInteger(MediaFormat.KEY_ROTATION) else 0
        val durUs = if (vIn.containsKey(MediaFormat.KEY_DURATION)) vIn.getLong(MediaFormat.KEY_DURATION) else 0L
        val (ow, oh) = sizeFor(w, h, edge)
        output.delete()
        val muxer = MediaMuxer(output.path, MediaMuxer.OutputFormat.MUXER_OUTPUT_MPEG_4)
        // the turn the camera wrote, so a portrait clip stays upright
        if (rotation == 90 || rotation == 180 || rotation == 270) muxer.setOrientationHint(rotation)
        try {
            val vTrack = Video(input, vIdx, vIn, ow, oh, bitrate, durUs)
            try {
                vTrack.run(muxer, aIn, input, aIdx)
            } finally {
                vTrack.release()
            }
            muxer.stop()
        } catch (e: Cancelled) {
            runCatching { muxer.release() }
            output.delete()
            return "error: cancelled"
        } finally {
            runCatching { muxer.release() }
        }
        done = 1.0
        return "ok"
    }

    // the new size: the short side at most [edge], the long one in step,
    // both even, never larger than the original
    private fun sizeFor(w: Int, h: Int, edge: Int): Pair<Int, Int> {
        val short = minOf(w, h)
        val k = if (short > edge) edge.toDouble() / short else 1.0
        fun even(x: Double) = maxOf(2, (Math.round(x / 2.0) * 2).toInt())
        return Pair(even(w * k), even(h * k))
    }

    private inner class Video(
        private val input: File,
        private val idx: Int,
        private val inFormat: MediaFormat,
        private val ow: Int,
        private val oh: Int,
        private val bitrate: Int,
        private val durUs: Long,
    ) {
        private val extractor = MediaExtractor()
        private lateinit var encoder: MediaCodec
        private lateinit var decoder: MediaCodec
        private lateinit var gl: Gl
        private var encoderStarted = false
        private var decoderStarted = false

        fun release() {
            runCatching { extractor.release() }
            if (decoderStarted) runCatching { decoder.stop() }
            if (::decoder.isInitialized) runCatching { decoder.release() }
            if (encoderStarted) runCatching { encoder.stop() }
            if (::encoder.isInitialized) runCatching { encoder.release() }
            if (::gl.isInitialized) runCatching { gl.release() }
        }

        fun run(muxer: MediaMuxer, aFormat: MediaFormat?, file: File, aIdx: Int) {
            extractor.setDataSource(input.path)
            extractor.selectTrack(idx)
            val out = MediaFormat.createVideoFormat(MediaFormat.MIMETYPE_VIDEO_AVC, ow, oh).apply {
                setInteger(MediaFormat.KEY_COLOR_FORMAT, MediaCodecInfo.CodecCapabilities.COLOR_FormatSurface)
                setInteger(MediaFormat.KEY_BIT_RATE, bitrate)
                setInteger(MediaFormat.KEY_FRAME_RATE, 30)
                setInteger(MediaFormat.KEY_I_FRAME_INTERVAL, 2)
            }
            // android 12 and later may raise the rate to a quality floor of
            // its own (about 2.5 mbit at 720p): a clip then lands a little
            // bigger than asked, never worse looking
            encoder = MediaCodec.createEncoderByType(MediaFormat.MIMETYPE_VIDEO_AVC)
            encoder.configure(out, null, null, MediaCodec.CONFIGURE_FLAG_ENCODE)
            gl = Gl(encoder.createInputSurface(), ow, oh)
            encoder.start()
            encoderStarted = true
            val mime = inFormat.getString(MediaFormat.KEY_MIME)!!
            // an hdr clip (hlg, pq) is asked for in sdr, where the phone can
            if (Build.VERSION.SDK_INT >= 31) {
                inFormat.setInteger(MediaFormat.KEY_COLOR_TRANSFER_REQUEST, MediaFormat.COLOR_TRANSFER_SDR_VIDEO)
            }
            decoder = MediaCodec.createDecoderByType(mime)
            decoder.configure(inFormat, gl.decodeSurface, null, 0)
            decoder.start()
            decoderStarted = true

            val info = MediaCodec.BufferInfo()
            var inDone = false
            var decDone = false
            var encDone = false
            var vTrack = -1
            var aTrack = -1
            var started = false
            var lastKept = Long.MIN_VALUE
            // the sound's samples, written once the muxer has started
            fun writeAudio() {
                if (aFormat == null || aTrack < 0) return
                val ax = MediaExtractor()
                try {
                    ax.setDataSource(file.path)
                    ax.selectTrack(aIdx)
                    val buf = ByteBuffer.allocate(maxOf(256 * 1024, if (aFormat.containsKey(MediaFormat.KEY_MAX_INPUT_SIZE)) aFormat.getInteger(MediaFormat.KEY_MAX_INPUT_SIZE) else 0))
                    val ai = MediaCodec.BufferInfo()
                    while (true) {
                        if (cancelled) throw Cancelled()
                        val n = ax.readSampleData(buf, 0)
                        if (n < 0) break
                        ai.set(0, n, ax.sampleTime, if (ax.sampleFlags and MediaExtractor.SAMPLE_FLAG_SYNC != 0) MediaCodec.BUFFER_FLAG_KEY_FRAME else 0)
                        muxer.writeSampleData(aTrack, buf, ai)
                        ax.advance()
                    }
                } finally {
                    ax.release()
                }
            }

            while (!encDone) {
                if (cancelled) throw Cancelled()
                if (!inDone) {
                    val i = decoder.dequeueInputBuffer(10_000)
                    if (i >= 0) {
                        val b = decoder.getInputBuffer(i)!!
                        val n = extractor.readSampleData(b, 0)
                        if (n < 0) {
                            decoder.queueInputBuffer(i, 0, 0, 0, MediaCodec.BUFFER_FLAG_END_OF_STREAM)
                            inDone = true
                        } else {
                            decoder.queueInputBuffer(i, 0, n, extractor.sampleTime, 0)
                            extractor.advance()
                        }
                    }
                }
                if (!decDone) {
                    val o = decoder.dequeueOutputBuffer(info, 10_000)
                    if (o >= 0) {
                        val eos = info.flags and MediaCodec.BUFFER_FLAG_END_OF_STREAM != 0
                        // at most thirty frames a second: a 60 fps clip
                        // keeps every other one
                        val keep = info.size > 0 && (lastKept == Long.MIN_VALUE || info.presentationTimeUs - lastKept >= 30_000)
                        decoder.releaseOutputBuffer(o, keep)
                        if (keep) {
                            lastKept = info.presentationTimeUs
                            gl.awaitFrame()
                            gl.draw()
                            gl.present(info.presentationTimeUs * 1000)
                            if (durUs > 0) done = (info.presentationTimeUs.toDouble() / durUs).coerceIn(0.0, 0.99)
                        }
                        if (eos) {
                            encoder.signalEndOfInputStream()
                            decDone = true
                        }
                    }
                }
                var drained = false
                while (!drained) {
                    val e = encoder.dequeueOutputBuffer(info, if (decDone) 10_000 else 0)
                    when {
                        e == MediaCodec.INFO_TRY_AGAIN_LATER -> drained = true
                        e == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED -> {
                            vTrack = muxer.addTrack(encoder.outputFormat)
                            if (aFormat != null) aTrack = muxer.addTrack(aFormat)
                            muxer.start()
                            started = true
                        }
                        e >= 0 -> {
                            val b = encoder.getOutputBuffer(e)!!
                            if (info.flags and MediaCodec.BUFFER_FLAG_CODEC_CONFIG != 0) info.size = 0
                            if (info.size > 0 && started) {
                                b.position(info.offset)
                                b.limit(info.offset + info.size)
                                muxer.writeSampleData(vTrack, b, info)
                            }
                            encoder.releaseOutputBuffer(e, false)
                            if (info.flags and MediaCodec.BUFFER_FLAG_END_OF_STREAM != 0) {
                                encDone = true
                                drained = true
                            }
                        }
                    }
                }
            }
            if (!started) throw IllegalStateException("no output")
            writeAudio()
        }
    }

    // the gl between the decoder and the encoder: the decoded frame lands
    // on an external texture and is drawn onto the encoder's surface at
    // the new size
    private class Gl(encoderSurface: Surface, private val w: Int, private val h: Int) {
        private val display: EGLDisplay = EGL14.eglGetDisplay(EGL14.EGL_DEFAULT_DISPLAY)
        private val context: EGLContext
        private val surface: EGLSurface
        private val tex: Int
        private val texture: SurfaceTexture
        val decodeSurface: Surface
        private val program: Int
        private val lock = Object()
        private var frameReady = false
        private val thread = HandlerThread("kryfo-shrink-frames").also { it.start() }
        private val matrix = FloatArray(16)
        private val quad: FloatBuffer = ByteBuffer.allocateDirect(16 * 4).order(ByteOrder.nativeOrder()).asFloatBuffer().apply {
            put(floatArrayOf(-1f, -1f, 0f, 0f, 1f, -1f, 1f, 0f, -1f, 1f, 0f, 1f, 1f, 1f, 1f, 1f))
            position(0)
        }

        init {
            val v = IntArray(2)
            check(EGL14.eglInitialize(display, v, 0, v, 1))
            val attrs = intArrayOf(
                EGL14.EGL_RED_SIZE, 8, EGL14.EGL_GREEN_SIZE, 8, EGL14.EGL_BLUE_SIZE, 8,
                EGL14.EGL_RENDERABLE_TYPE, EGL14.EGL_OPENGL_ES2_BIT,
                EGLExt.EGL_RECORDABLE_ANDROID, 1, EGL14.EGL_NONE,
            )
            val configs = arrayOfNulls<EGLConfig>(1)
            val num = IntArray(1)
            check(EGL14.eglChooseConfig(display, attrs, 0, configs, 0, 1, num, 0) && num[0] > 0)
            context = EGL14.eglCreateContext(
                display, configs[0], EGL14.EGL_NO_CONTEXT,
                intArrayOf(EGL14.EGL_CONTEXT_CLIENT_VERSION, 2, EGL14.EGL_NONE), 0,
            )
            surface = EGL14.eglCreateWindowSurface(display, configs[0], encoderSurface, intArrayOf(EGL14.EGL_NONE), 0)
            check(EGL14.eglMakeCurrent(display, surface, surface, context))
            val t = IntArray(1)
            GLES20.glGenTextures(1, t, 0)
            tex = t[0]
            GLES20.glBindTexture(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, tex)
            GLES20.glTexParameteri(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, GLES20.GL_TEXTURE_MIN_FILTER, GLES20.GL_LINEAR)
            GLES20.glTexParameteri(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, GLES20.GL_TEXTURE_MAG_FILTER, GLES20.GL_LINEAR)
            GLES20.glTexParameteri(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, GLES20.GL_TEXTURE_WRAP_S, GLES20.GL_CLAMP_TO_EDGE)
            GLES20.glTexParameteri(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, GLES20.GL_TEXTURE_WRAP_T, GLES20.GL_CLAMP_TO_EDGE)
            texture = SurfaceTexture(tex)
            // frames are told on a thread of their own: the loop waits on them
            texture.setOnFrameAvailableListener({
                synchronized(lock) {
                    frameReady = true
                    lock.notifyAll()
                }
            }, Handler(thread.looper))
            decodeSurface = Surface(texture)
            program = link(
                """
                uniform mat4 uTex;
                attribute vec4 aPos;
                attribute vec4 aUv;
                varying vec2 vUv;
                void main() { gl_Position = aPos; vUv = (uTex * aUv).xy; }
                """,
                """
                #extension GL_OES_EGL_image_external : require
                precision mediump float;
                varying vec2 vUv;
                uniform samplerExternalOES sTex;
                void main() { gl_FragColor = texture2D(sTex, vUv); }
                """,
            )
        }

        fun awaitFrame() {
            synchronized(lock) {
                val until = System.currentTimeMillis() + 2500
                while (!frameReady) {
                    val left = until - System.currentTimeMillis()
                    check(left > 0) { "frame wait" }
                    lock.wait(left)
                }
                frameReady = false
            }
            texture.updateTexImage()
        }

        fun draw() {
            texture.getTransformMatrix(matrix)
            GLES20.glViewport(0, 0, w, h)
            GLES20.glUseProgram(program)
            GLES20.glActiveTexture(GLES20.GL_TEXTURE0)
            GLES20.glBindTexture(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, tex)
            val pos = GLES20.glGetAttribLocation(program, "aPos")
            val uv = GLES20.glGetAttribLocation(program, "aUv")
            quad.position(0)
            GLES20.glVertexAttribPointer(pos, 2, GLES20.GL_FLOAT, false, 16, quad)
            GLES20.glEnableVertexAttribArray(pos)
            quad.position(2)
            GLES20.glVertexAttribPointer(uv, 2, GLES20.GL_FLOAT, false, 16, quad)
            GLES20.glEnableVertexAttribArray(uv)
            GLES20.glUniformMatrix4fv(GLES20.glGetUniformLocation(program, "uTex"), 1, false, matrix, 0)
            GLES20.glDrawArrays(GLES20.GL_TRIANGLE_STRIP, 0, 4)
        }

        fun present(ns: Long) {
            EGLExt.eglPresentationTimeANDROID(display, surface, ns)
            EGL14.eglSwapBuffers(display, surface)
        }

        fun release() {
            decodeSurface.release()
            texture.release()
            EGL14.eglMakeCurrent(display, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_CONTEXT)
            EGL14.eglDestroySurface(display, surface)
            EGL14.eglDestroyContext(display, context)
            EGL14.eglReleaseThread()
            EGL14.eglTerminate(display)
            thread.quitSafely()
        }

        private fun link(vs: String, fs: String): Int {
            fun shader(type: Int, src: String): Int {
                val s = GLES20.glCreateShader(type)
                GLES20.glShaderSource(s, src)
                GLES20.glCompileShader(s)
                val ok = IntArray(1)
                GLES20.glGetShaderiv(s, GLES20.GL_COMPILE_STATUS, ok, 0)
                check(ok[0] != 0) { "shader" }
                return s
            }
            val p = GLES20.glCreateProgram()
            GLES20.glAttachShader(p, shader(GLES20.GL_VERTEX_SHADER, vs))
            GLES20.glAttachShader(p, shader(GLES20.GL_FRAGMENT_SHADER, fs))
            GLES20.glLinkProgram(p)
            val ok = IntArray(1)
            GLES20.glGetProgramiv(p, GLES20.GL_LINK_STATUS, ok, 0)
            check(ok[0] != 0) { "program" }
            return p
        }
    }
}
