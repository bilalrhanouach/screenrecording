package com.example.screenrecord

import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.ServiceConnection
import android.hardware.display.DisplayManager
import android.hardware.display.VirtualDisplay
import android.media.MediaRecorder
import android.media.projection.MediaProjection
import android.media.projection.MediaProjectionManager
import android.os.Build
import android.os.Environment
import android.os.IBinder
import android.util.DisplayMetrics
import android.util.Log
import androidx.core.content.ContextCompat
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.PluginRegistry
import java.io.IOException

// This class combines the Plugin logic and MethodChannel handling
// It replaces the monolithic ScreenCaptureService.kt approach
class ScreenRecordPlugin : FlutterPlugin, ActivityAware, MethodChannel.MethodCallHandler, PluginRegistry.ActivityResultListener {
    
    private lateinit var channel: MethodChannel
    private var pluginBinding: FlutterPlugin.FlutterPluginBinding? = null
    private var activityBinding: ActivityPluginBinding? = null
    private var _result: MethodChannel.Result? = null

    // Media Logic
    private var mMediaRecorder: MediaRecorder? = null
    private var mMediaProjection: MediaProjection? = null
    private var mVirtualDisplay: VirtualDisplay? = null
    private var mMediaProjectionCallback: MediaProjectionCallback? = null
    private val SCREEN_RECORD_REQUEST_CODE = 333
    
    // Config
    private var mDisplayWidth: Int = 1280
    private var mDisplayHeight: Int = 720
    private var mScreenDensity: Int = 0
    private var videoName: String? = ""
    private var mFileName: String? = ""
    private var recordAudio: Boolean = false
    private var mVideoBitrate: Int = 8000000
    private var mFrameRate: Int = 30

    private val mProjectionManager: MediaProjectionManager by lazy {
        ContextCompat.getSystemService(pluginBinding!!.applicationContext, MediaProjectionManager::class.java)!!
    }

    private var serviceConnection: ServiceConnection? = null

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        pluginBinding = flutterPluginBinding
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "flutter_screen_recording")
        channel.setMethodCallHandler(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        pluginBinding = null
        channel.setMethodCallHandler(null)
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        activityBinding = binding
        binding.addActivityResultListener(this)
    }

    override fun onDetachedFromActivityForConfigChanges() {}

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        activityBinding = binding
        binding.addActivityResultListener(this)
    }

    override fun onDetachedFromActivity() {
        activityBinding?.removeActivityResultListener(this)
        activityBinding = null
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "startRecordScreen" -> {
                try {
                    _result = result
                    val title = call.argument<String>("title") ?: "Recording"
                    val message = call.argument<String>("message") ?: "Screen Recording Active"
                    videoName = call.argument<String>("name")
                    recordAudio = call.argument<Boolean>("audio") ?: false

                    // Calculate Resolution
                    val metrics = DisplayMetrics()
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                        activityBinding!!.activity.display?.getRealMetrics(metrics)
                    } else {
                        activityBinding!!.activity.windowManager.defaultDisplay.getMetrics(metrics)
                    }
                    mScreenDensity = metrics.densityDpi
                    
                    // Resolution Logic
                    val w = call.argument<Int>("width")
                    val h = call.argument<Int>("height")
                    if (w != null && h != null) {
                        mDisplayWidth = w
                        mDisplayHeight = h
                    } else {
                        calculateResolution(metrics)
                    }
                    
                    // Bitrate & FPS
                    mVideoBitrate = call.argument<Int>("bitrate") ?: (5 * mDisplayWidth * mDisplayHeight)
                    mFrameRate = call.argument<Int>("fps") ?: 30

                    // Request Permission
                    val permissionIntent = mProjectionManager.createScreenCaptureIntent()
                    activityBinding!!.activity.startActivityForResult(permissionIntent, SCREEN_RECORD_REQUEST_CODE)
                    
                    // We don't send result yet, we wait for onActivityResult
                } catch (e: Exception) {
                    result.success(false)
                }
            }
            "stopRecordScreen" -> {
                try {
                    stopRecordScreen()
                    result.success(mFileName) // Return the path of the video
                } catch (e: Exception) {
                    result.success("")
                }
            }
            else -> result.notImplemented()
        }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode == SCREEN_RECORD_REQUEST_CODE) {
            if (resultCode == android.app.Activity.RESULT_OK && data != null) {
                // Start the Foreground Service (Native Reference Style)
                val context = pluginBinding!!.applicationContext
                ForegroundService.startService(context, "Screen Recording", "Recording...", recordAudio)
                
                val intentConnection = Intent(context, ForegroundService::class.java)
                serviceConnection = object : ServiceConnection {
                    override fun onServiceConnected(name: ComponentName?, service: IBinder?) {
                        try {
                            startRecordingLogic()
                            mMediaProjection = mProjectionManager.getMediaProjection(resultCode, data)
                            mMediaProjectionCallback = MediaProjectionCallback()
                            mMediaProjection?.registerCallback(mMediaProjectionCallback!!, null)
                            mVirtualDisplay = createVirtualDisplay()
                            _result?.success(true)
                        } catch (e: Exception) {
                             Log.e("TAG", "Error starting recording: ${e.message}")
                            _result?.success(false)
                        }
                    }
                    override fun onServiceDisconnected(name: ComponentName?) {}
                }
                context.bindService(intentConnection, serviceConnection!!, Context.BIND_AUTO_CREATE)
            } else {
                _result?.success(false)
            }
            return true
        }
        return false
    }

    private fun startRecordingLogic() {
         if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            mMediaRecorder = MediaRecorder(pluginBinding!!.applicationContext)
        } else {
            mMediaRecorder = MediaRecorder()
        }
        
        // File Path
        // Use app-specific storage to avoid Android 11+ Scoped Storage issues causing failures
        val dir = pluginBinding!!.applicationContext.getExternalFilesDir(Environment.DIRECTORY_MOVIES)
        if (dir != null && !dir.exists()) dir.mkdirs()
        mFileName = "${dir?.absolutePath}/$videoName.mp4"

        mMediaRecorder?.apply {
            setVideoSource(MediaRecorder.VideoSource.SURFACE)
            if (recordAudio) {
                setAudioSource(MediaRecorder.AudioSource.MIC)
            }
            setOutputFormat(MediaRecorder.OutputFormat.MPEG_4)
            setVideoEncoder(MediaRecorder.VideoEncoder.H264)
            if (recordAudio) setAudioEncoder(MediaRecorder.AudioEncoder.AAC)
            
            setVideoEncodingBitRate(mVideoBitrate)
            setVideoFrameRate(mFrameRate)
            setVideoSize(mDisplayWidth, mDisplayHeight)
            setOutputFile(mFileName)
            prepare()
            start()
        }
    }

    private fun stopRecordScreen() {
        try {
            // 1. Prevent Double Stoppage Logic if needed, or just safe-guard components
            // Note: We don't have a global isRecording flag in this snippet, but we can rely on null checks if we null things out.
            
            mMediaRecorder?.apply {
                try {
                    stop()
                } catch (e: Exception) {
                    // stop() can fail if called too quickly or if already stopped. Ignore.
                    Log.e("ScreenRecordPlugin", "MediaRecorder stop failed: ${e.message}")
                }
                reset()
                release() // Release resources
            }
            mMediaRecorder = null // Prevent re-use or double stop

            stopScreenSharing()

            // Stop service
            pluginBinding?.applicationContext?.let { context ->
                if (serviceConnection != null) {
                    try {
                        context.unbindService(serviceConnection!!)
                    } catch (e: Exception) {
                        Log.e("ScreenRecordPlugin", "Unbind failed: ${e.message}")
                    }
                    serviceConnection = null // CRITICAL: Prevent double unbind
                }
                ForegroundService.stopService(context)
            }
        } catch (e: Exception) {
             Log.e("ScreenRecordPlugin", "General stop error: ${e.message}")
        }
    }

    private fun stopScreenSharing() {
        mVirtualDisplay?.release()
        mVirtualDisplay = null
        mMediaProjection?.stop()
        mMediaProjection = null // Prevent double usage
    }

    private fun createVirtualDisplay(): VirtualDisplay? {
        if (mMediaProjection == null) return null
        return mMediaProjection?.createVirtualDisplay(
            "ScreenRecord",
            mDisplayWidth, mDisplayHeight, mScreenDensity,
            DisplayManager.VIRTUAL_DISPLAY_FLAG_AUTO_MIRROR,
            mMediaRecorder?.surface, null, null
        )
    }
    
    inner class MediaProjectionCallback : MediaProjection.Callback() {
        override fun onStop() {
            // This is called when projection stops. 
            // If we manually stopped it in stopScreenSharing(), we don't want to re-trigger the whole shutdown if it's already happening.
            // But if the system stops it (user revocation), we DO want to clean up.
            
            // Simple check: if mMediaRecorder is already null, we probably initiated the stop.
            if (mMediaRecorder != null) {
                stopRecordScreen()
            }
        }
    }

    private fun calculateResolution(metrics: DisplayMetrics) {
        // Simple logic to keep resolution sane, matching reference approach
        mDisplayHeight = metrics.heightPixels
        mDisplayWidth = metrics.widthPixels
    }
}
