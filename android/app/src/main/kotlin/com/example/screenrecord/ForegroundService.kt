package com.example.screenrecord

import android.Manifest
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.os.IBinder
import androidx.core.app.ActivityCompat
import androidx.core.app.NotificationCompat
import androidx.core.content.ContextCompat
import android.view.Display
import android.util.Log
import android.app.Activity
import android.os.Binder

class ForegroundService : Service() {
    private val CHANNEL_ID = "ForegroundService Channel"
    private val REQUEST_CODE_MEDIA_PROJECTION = 1001

    companion object {
        fun startService(context: Context, title: String, message: String, recordAudio: Boolean) {
            try {
                val startIntent = Intent(context, ForegroundService::class.java)
                startIntent.putExtra("messageExtra", message)
                startIntent.putExtra("titleExtra", title)
                startIntent.putExtra("audioExtra", recordAudio)
                ContextCompat.startForegroundService(context, startIntent)
            } catch (err: Exception) {
                // Log error
            }
        }

        fun stopService(context: Context) {
            val stopIntent = Intent(context, ForegroundService::class.java)
                .setAction(ACTION_STOP)
            context.startService(stopIntent)
        }

        const val ACTION_STOP = "com.foregroundservice.ACTION_STOP"
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACTION_STOP) {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                stopForeground(STOP_FOREGROUND_REMOVE)
            } else {
                stopForeground(true)
            }
            stopSelf()
            return START_NOT_STICKY
        } else {
            // Check permissions for Android 14+
            if (Build.VERSION.SDK_INT >= 34) { // UPSIDE_DOWN_CAKE
                 if (ContextCompat.checkSelfPermission(this, Manifest.permission.FOREGROUND_SERVICE_MEDIA_PROJECTION) == PackageManager.PERMISSION_DENIED) {
                     // Permission should be requested in Activity.
                     // If we proceed, we will crash. So we should stop.
                     stopSelf()
                     return START_NOT_STICKY
                 }
            }
            
            startForegroundServiceWithNotification(intent)
            return START_STICKY
        }
    }

    private fun startForegroundServiceWithNotification(intent: Intent?) {
        val title = intent?.getStringExtra("titleExtra") ?: "Screen Recorder"
        val message = intent?.getStringExtra("messageExtra") ?: "Recording in progress..."
        val recordAudio = intent?.getBooleanExtra("audioExtra", false) ?: false

        createNotificationChannel()
        
        // Intent to open the app when notification is clicked
        val notificationIntent = Intent(this, MainActivity::class.java)
        val pendingIntent = PendingIntent.getActivity(
            this, 0, notificationIntent, PendingIntent.FLAG_IMMUTABLE
        )

        val notification = NotificationCompat.Builder(this, CHANNEL_ID)
            .setContentTitle(title)
            .setContentText(message)
            .setSmallIcon(android.R.drawable.ic_media_play) // Using a standard icon for now
            .setContentIntent(pendingIntent)
            .setOngoing(true)
            .build()

        // Correct foreground service types for Android 14
        Log.d("ForegroundService", "Preparing to start foreground service. recordAudio=$recordAudio")
        if (Build.VERSION.SDK_INT >= 34) { // UPSIDE_DOWN_CAKE
             try {
                 var serviceTypes = android.content.pm.ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PROJECTION
                 if (recordAudio) {
                     serviceTypes = serviceTypes or android.content.pm.ServiceInfo.FOREGROUND_SERVICE_TYPE_MICROPHONE
                 }
                 Log.d("ForegroundService", "Starting foreground with types: $serviceTypes")
                 startForeground(1, notification, serviceTypes)
                 Log.d("ForegroundService", "Foreground service started successfully (Android 14+)")
             } catch (e: Exception) {
                 // Prevent crash if permission missing
                 Log.e("ForegroundService", "Failed to start foreground service: ${e.message}")
                 e.printStackTrace()
                 stopSelf() 
             }
        } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
             try {
                Log.d("ForegroundService", "Starting foreground with type MEDIA_PROJECTION (Android Q+)")
                startForeground(1, notification, android.content.pm.ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PROJECTION)
             } catch (e: Exception) {
                 Log.e("ForegroundService", "Failed to start foreground service: ${e.message}")
                 e.printStackTrace()
                 stopSelf()
             }
        } else {
             Log.d("ForegroundService", "Starting foreground (Legacy)")
             startForeground(1, notification)
        }
    }

    override fun onBind(intent: Intent): IBinder {
        Log.d("ForegroundService", "onBind called")
        return Binder()
    }

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val serviceChannel = NotificationChannel(
                CHANNEL_ID, "Screen Recording Channel", NotificationManager.IMPORTANCE_LOW
            )
            val manager = getSystemService(NotificationManager::class.java)
            manager!!.createNotificationChannel(serviceChannel)
        }
    }
}
