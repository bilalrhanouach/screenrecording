package com.example.screenrecord

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings

/**
 * Helper object for managing overlay permission (Draw over other apps).
 * This is required for displaying floating windows on top of other apps.
 */
object OverlayPermissionHelper {
    const val REQUEST_CODE = 5469

    /**
     * Checks if the app has permission to draw overlays.
     * 
     * @param context The application context
     * @return true if the app can draw overlays, false otherwise
     */
    fun canDrawOverlays(context: Context): Boolean {
        return if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) {
            // Permission not required for Android versions below 6.0 (API 23)
            true
        } else {
            Settings.canDrawOverlays(context)
        }
    }

    /**
     * Requests overlay permission by launching the system settings screen.
     * The user must manually grant "Display over other apps" permission.
     * 
     * @param activity The activity to use for starting the settings intent
     */
    fun requestOverlayPermission(activity: Activity) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            val intent = Intent(
                Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                Uri.parse("package:" + activity.packageName)
            )
            activity.startActivityForResult(intent, REQUEST_CODE)
        }
    }
}
