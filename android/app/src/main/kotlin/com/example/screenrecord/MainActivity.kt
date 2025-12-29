package com.example.screenrecord

import android.content.Intent
import android.os.Build
import android.provider.Settings
import android.util.Log
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.GeneratedPluginRegistrant
import com.example.screenrecord.services.FloatingWindowService

class MainActivity: FlutterActivity() {
    
    companion object {
        private const val TAG = "MainActivity"
        private const val CHANNEL = "com.example.screenrecord/floating"
    }
    
    private var methodChannel: MethodChannel? = null
    
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        GeneratedPluginRegistrant.registerWith(flutterEngine)
        
        // Add our custom plugin manually
        flutterEngine.plugins.add(ScreenRecordPlugin())
        
        // Cache the Flutter engine for use by FloatingWindowService
        FlutterEngineCache.getInstance().put("main_engine", flutterEngine)
        
        // Set up method channel for floating window control
        methodChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
        methodChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "startFloatingWindow" -> {
                    Log.d(TAG, "Received startFloatingWindow call")
                    startFloatingWindowService()
                    result.success(null)
                }
                "stopFloatingWindow" -> {
                    Log.d(TAG, "Received stopFloatingWindow call")
                    stopFloatingWindowService()
                    result.success(null)
                }
                "isFloatingWindowVisible" -> {
                    result.success(FloatingWindowService.isRunning)
                }
                "checkOverlayPermission" -> {
                    val hasPermission = OverlayPermissionHelper.canDrawOverlays(this)
                    result.success(hasPermission)
                }
                "requestOverlayPermission" -> {
                    OverlayPermissionHelper.requestOverlayPermission(this)
                    result.success(null)
                }
                else -> {
                    Log.w(TAG, "Unknown method call: ${call.method}")
                    result.notImplemented()
                }
            }
        }
    }
    
    /**
     * Starts the floating window overlay service.
     * Checks for overlay permission first and requests it if needed.
     */
    private fun startFloatingWindowService() {
        if (OverlayPermissionHelper.canDrawOverlays(this)) {
            Log.d(TAG, "Overlay permission granted, starting FloatingWindowService")
            val intent = Intent(this, FloatingWindowService::class.java)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                startForegroundService(intent)
            } else {
                startService(intent)
            }
        } else {
            Log.d(TAG, "Overlay permission not granted, requesting permission")
            OverlayPermissionHelper.requestOverlayPermission(this)
        }
    }
    
    /**
     * Stops the floating window overlay service.
     */
    private fun stopFloatingWindowService() {
        Log.d(TAG, "Stopping FloatingWindowService")
        val intent = Intent(this, FloatingWindowService::class.java)
        stopService(intent)
    }
    
    /**
     * Handles the result from overlay permission request.
     */
    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        
        if (requestCode == OverlayPermissionHelper.REQUEST_CODE) {
            if (OverlayPermissionHelper.canDrawOverlays(this)) {
                Log.d(TAG, "Overlay permission granted after request")
                // Permission granted, start the service
                startFloatingWindowService()
            } else {
                Log.w(TAG, "Overlay permission denied by user")
                // Notify Flutter that permission was denied
                methodChannel?.invokeMethod("onOverlayPermissionDenied", null)
            }
        }
    }
    
    override fun onDestroy() {
        super.onDestroy()
        // Remove from cache when activity is destroyed
        FlutterEngineCache.getInstance().remove("main_engine")
    }
}
