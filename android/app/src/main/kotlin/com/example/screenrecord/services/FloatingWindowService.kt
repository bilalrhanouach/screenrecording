package com.example.screenrecord.services

import android.animation.Animator
import android.animation.AnimatorListenerAdapter
import android.animation.AnimatorSet
import android.animation.ObjectAnimator
import android.animation.ValueAnimator
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.graphics.Color
import android.graphics.PixelFormat
import android.graphics.drawable.GradientDrawable
import android.os.Build
import android.os.IBinder
import android.util.DisplayMetrics
import android.util.Log
import android.view.Gravity
import android.view.MotionEvent
import android.view.View
import android.view.WindowManager
import android.view.animation.AccelerateDecelerateInterpolator
import android.widget.ImageButton
import android.widget.LinearLayout
import androidx.core.app.NotificationCompat
import com.example.screenrecord.MainActivity
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.plugin.common.MethodChannel

/**
 * FloatingWindowService - Manages floating action buttons overlay.
 * 
 * This service displays draggable floating buttons on top of other apps
 * to control screen recording (REC, Stop, Close).
 * 
 * Design tokens (Guild Book compliant):
 * - Button size: 56dp (optimal tap target: 44-56pt)
 * - Spacing: 8dp between buttons
 * - Accent green: #00D87E
 * - Warning red: #FF5459
 * - Close gray: #9CA3AF (Lightness 80, desaturated)
 * - Shadow: elevation=8 (Y=8, blur=16)
 * - Icon size: 24dp, white, centered
 */
class FloatingWindowService : Service(), View.OnClickListener {

    companion object {
        private const val TAG = "FloatingWindowService"
        private const val CHANNEL_ID = "floating_window_channel"
        private const val NOTIFICATION_ID = 1001
        private const val METHOD_CHANNEL_NAME = "com.example.screenrecord/floating"
        
        // Notification action intents
        const val ACTION_CLOSE = "com.example.screenrecord.ACTION_CLOSE_FLOATING"
        const val ACTION_MINIMIZE = "com.example.screenrecord.ACTION_MINIMIZE_FLOATING"
        
        // =====================================================================
        // DESIGN TOKENS (Guild Book Compliant)
        // =====================================================================
        
        // Button dimensions
        private const val BUTTON_SIZE_DP = 56        // Optimal tap target (44-56pt)
        private const val BUTTON_SPACING_DP = 8      // Spacing between buttons
        private const val CONTAINER_PADDING_DP = 8   // Padding around button group
        private const val ICON_SIZE_DP = 24          // Icon inside button
        private const val CORNER_RADIUS_DP = 16      // Container corner radius
        
        // Colors
        private const val ACCENT_GREEN = 0xFF00D87E.toInt()    // REC button - accent green
        private const val WARNING_RED = 0xFFFF5459.toInt()     // STOP button - warning red
        private const val CLOSE_GRAY = 0xFF9CA3AF.toInt()      // CLOSE button - secondary gray
        private const val INACTIVE_GRAY = 0xFF4B5563.toInt()   // Dimmed inactive state
        private const val SURFACE_DARK = 0xFF1E1E1E.toInt()    // Container background
        private const val ICON_WHITE = 0xFFFFFFFF.toInt()      // Icon color
        
        // Shadow/Elevation
        private const val BUTTON_ELEVATION_DP = 8f   // Soft shadow (Y=8, blur~16)
        private const val CONTAINER_ELEVATION_DP = 4f
        
        // Position offsets from screen edge
        private const val EDGE_MARGIN_DP = 16
        private const val INITIAL_Y_OFFSET_DP = 200
        
        // Animation durations
        private const val TAP_ANIMATION_DURATION = 100L    // Scale down/up on tap
        private const val PULSE_ANIMATION_DURATION = 2000L // Pulse cycle duration
        
        // Service state tracking
        var isRunning = false
        
        fun startService(context: Context) {
            val intent = Intent(context, FloatingWindowService::class.java)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(intent)
            } else {
                context.startService(intent)
            }
        }
        
        fun stopService(context: Context) {
            val intent = Intent(context, FloatingWindowService::class.java)
            context.stopService(intent)
        }
    }

    private lateinit var windowManager: WindowManager
    private lateinit var floatingContainer: LinearLayout
    private lateinit var layoutParams: WindowManager.LayoutParams
    
    private var methodChannel: MethodChannel? = null
    
    // Drag tracking variables
    private var initialX = 0
    private var initialY = 0
    private var initialTouchX = 0f
    private var initialTouchY = 0f
    private var isDragging = false
    private val dragThreshold = 10f  // Minimum movement to consider as drag
    
    // Button references
    private lateinit var recButton: ImageButton
    private lateinit var stopButton: ImageButton
    private lateinit var closeButton: ImageButton
    
    // Screen dimensions
    private var screenWidth = 0
    private var screenHeight = 0
    
    // Recording state
    private var isRecording = false
    
    // Pulse animation reference (to cancel when needed)
    private var pulseAnimator: ObjectAnimator? = null
    
    // Window visibility state (for minimize toggle)
    private var isWindowVisible = false

    override fun onCreate() {
        super.onCreate()
        Log.d(TAG, "FloatingWindowService created")
        isRunning = true
        
        windowManager = getSystemService(Context.WINDOW_SERVICE) as WindowManager
        
        // Get screen dimensions
        val displayMetrics = DisplayMetrics()
        @Suppress("DEPRECATION")
        windowManager.defaultDisplay.getMetrics(displayMetrics)
        screenWidth = displayMetrics.widthPixels
        screenHeight = displayMetrics.heightPixels
        
        // Setup method channel for Flutter communication
        setupMethodChannel()
        
        // Create the floating UI
        createFloatingWindow()
        
        // Set initial button states
        updateButtonStates()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        Log.d(TAG, "FloatingWindowService started with action: ${intent?.action}")
        
        // Handle notification action intents
        when (intent?.action) {
            ACTION_CLOSE -> {
                Log.d(TAG, "Close action received from notification")
                stopSelf()
                return START_NOT_STICKY
            }
            ACTION_MINIMIZE -> {
                Log.d(TAG, "Minimize action received from notification")
                toggleWindowVisibility()
                return START_STICKY
            }
        }
        
        // Start as foreground service with notification
        startForegroundWithNotification()
        
        // Add floating window to screen (only if not already added)
        if (!isWindowVisible) {
            try {
                windowManager.addView(floatingContainer, layoutParams)
                isWindowVisible = true
                Log.d(TAG, "Floating window added to screen")
            } catch (e: Exception) {
                Log.e(TAG, "Failed to add floating window: ${e.message}")
                stopSelf()
            }
        }
        
        return START_STICKY
    }
    
    /**
     * Toggles the visibility of the floating window.
     */
    private fun toggleWindowVisibility() {
        try {
            if (isWindowVisible) {
                windowManager.removeView(floatingContainer)
                isWindowVisible = false
                Log.d(TAG, "Floating window hidden")
            } else {
                windowManager.addView(floatingContainer, layoutParams)
                isWindowVisible = true
                Log.d(TAG, "Floating window shown")
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error toggling window visibility: ${e.message}")
        }
    }

    override fun onDestroy() {
        super.onDestroy()
        Log.d(TAG, "FloatingWindowService destroyed")
        isRunning = false
        
        // Stop pulse animation
        pulseAnimator?.cancel()
        pulseAnimator = null
        
        // Remove floating window
        try {
            if (::floatingContainer.isInitialized) {
                windowManager.removeView(floatingContainer)
            }
        } catch (e: Exception) {
            Log.e(TAG, "Error removing floating window: ${e.message}")
        }
        
        // Stop foreground
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
            stopForeground(STOP_FOREGROUND_REMOVE)
        } else {
            @Suppress("DEPRECATION")
            stopForeground(true)
        }
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onClick(v: View?) {
        // Only handle click if not dragging
        if (!isDragging) {
            when (v) {
                recButton -> onRecButtonClick()
                stopButton -> onStopButtonClick()
                closeButton -> onCloseButtonClick()
            }
        }
    }

    private fun setupMethodChannel() {
        try {
            val flutterEngine = FlutterEngineCache.getInstance().get("main_engine")
            if (flutterEngine != null) {
                methodChannel = MethodChannel(
                    flutterEngine.dartExecutor.binaryMessenger,
                    METHOD_CHANNEL_NAME
                )
                Log.d(TAG, "Method channel setup successfully")
            } else {
                Log.w(TAG, "Flutter engine not found in cache")
            }
        } catch (e: Exception) {
            Log.e(TAG, "Failed to setup method channel: ${e.message}")
        }
    }

    private fun createFloatingWindow() {
        try {
            val density = resources.displayMetrics.density
            
            // Convert dp to px
            val buttonSizePx = (BUTTON_SIZE_DP * density).toInt()
            val spacingPx = (BUTTON_SPACING_DP * density).toInt()
            val paddingPx = (CONTAINER_PADDING_DP * density).toInt()
            val cornerRadiusPx = CORNER_RADIUS_DP * density
            val edgeMarginPx = (EDGE_MARGIN_DP * density).toInt()
            val initialYPx = (INITIAL_Y_OFFSET_DP * density).toInt()
            
            // Calculate container dimensions
            // Height = padding + 3 buttons + 2 spacings + padding
            val containerHeight = paddingPx + (buttonSizePx * 3) + (spacingPx * 2) + paddingPx
            val containerWidth = paddingPx + buttonSizePx + paddingPx
            
            // Calculate initial position (bottom-right corner)
            val initialX = screenWidth - containerWidth - edgeMarginPx
            val initialY = screenHeight - containerHeight - initialYPx
            
            // Create layout params for the floating window
            layoutParams = WindowManager.LayoutParams(
                WindowManager.LayoutParams.WRAP_CONTENT,
                WindowManager.LayoutParams.WRAP_CONTENT,
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O)
                    WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
                else
                    @Suppress("DEPRECATION")
                    WindowManager.LayoutParams.TYPE_PHONE,
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                        WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
                PixelFormat.TRANSLUCENT
            ).apply {
                gravity = Gravity.TOP or Gravity.START
                x = initialX
                y = initialY
            }
            
            // Create container layout (vertical stack of buttons)
            floatingContainer = LinearLayout(this).apply {
                orientation = LinearLayout.VERTICAL
                setPadding(paddingPx, paddingPx, paddingPx, paddingPx)
                
                // Semi-transparent dark background with rounded corners
                background = createRoundedBackground(
                    color = SURFACE_DARK,
                    alpha = 0.95f,
                    radiusPx = cornerRadiusPx
                )
                elevation = CONTAINER_ELEVATION_DP * density
            }
            
            // Create REC button (Accent Green)
            recButton = createFloatingButton(
                sizePx = buttonSizePx,
                backgroundColor = ACCENT_GREEN,
                iconRes = android.R.drawable.ic_media_play,
                contentDesc = "Start Recording"
            )
            
            // Create Stop button (Warning Red - initially dimmed)
            stopButton = createFloatingButton(
                sizePx = buttonSizePx,
                backgroundColor = INACTIVE_GRAY,  // Start dimmed
                iconRes = android.R.drawable.ic_media_pause,
                contentDesc = "Stop Recording"
            )
            
            // Create Close button (Secondary Gray)
            closeButton = createFloatingButton(
                sizePx = buttonSizePx,
                backgroundColor = CLOSE_GRAY,
                iconRes = android.R.drawable.ic_menu_close_clear_cancel,
                contentDesc = "Close Overlay"
            )
            
            // Layout params for buttons with spacing
            val buttonLayoutParams = LinearLayout.LayoutParams(buttonSizePx, buttonSizePx).apply {
                setMargins(0, 0, 0, spacingPx)
            }
            val lastButtonLayoutParams = LinearLayout.LayoutParams(buttonSizePx, buttonSizePx)
            
            // Add buttons to container
            floatingContainer.addView(recButton, buttonLayoutParams)
            floatingContainer.addView(stopButton, buttonLayoutParams)
            floatingContainer.addView(closeButton, lastButtonLayoutParams)
            
            // Setup drag & drop
            setupDragAndDrop()
            
        } catch (e: Exception) {
            Log.e(TAG, "Error creating floating layout: ${e.message}")
            stopSelf()
        }
    }

    private fun createFloatingButton(
        sizePx: Int,
        backgroundColor: Int,
        iconRes: Int,
        contentDesc: String
    ): ImageButton {
        val density = resources.displayMetrics.density
        val iconSizePx = (ICON_SIZE_DP * density).toInt()
        
        return ImageButton(this).apply {
            // Set icon
            setImageResource(iconRes)
            setColorFilter(ICON_WHITE)
            scaleType = android.widget.ImageView.ScaleType.CENTER_INSIDE
            
            // Icon padding to achieve 24dp icon inside 56dp button
            val iconPadding = (sizePx - iconSizePx) / 2
            setPadding(iconPadding, iconPadding, iconPadding, iconPadding)
            
            // Circular background with accent color
            background = createCircularBackground(backgroundColor)
            
            // Soft shadow (Y=8, blur=16, opacity=0.2)
            elevation = BUTTON_ELEVATION_DP * density
            
            // Accessibility
            contentDescription = contentDesc
            
            // Click listener
            setOnClickListener(this@FloatingWindowService)
        }
    }

    private fun createCircularBackground(color: Int): GradientDrawable {
        return GradientDrawable().apply {
            shape = GradientDrawable.OVAL
            setColor(color)
        }
    }

    private fun createRoundedBackground(
        color: Int,
        alpha: Float,
        radiusPx: Float
    ): GradientDrawable {
        val colorWithAlpha = Color.argb(
            (alpha * 255).toInt(),
            Color.red(color),
            Color.green(color),
            Color.blue(color)
        )
        return GradientDrawable().apply {
            shape = GradientDrawable.RECTANGLE
            cornerRadius = radiusPx
            setColor(colorWithAlpha)
        }
    }

    private fun setupDragAndDrop() {
        floatingContainer.setOnTouchListener { _, event ->
            when (event.action) {
                MotionEvent.ACTION_DOWN -> {
                    // Remember initial position
                    initialX = layoutParams.x
                    initialY = layoutParams.y
                    initialTouchX = event.rawX
                    initialTouchY = event.rawY
                    isDragging = false
                    true
                }
                MotionEvent.ACTION_MOVE -> {
                    val deltaX = event.rawX - initialTouchX
                    val deltaY = event.rawY - initialTouchY
                    
                    // Check if movement exceeds drag threshold
                    if (Math.abs(deltaX) > dragThreshold || Math.abs(deltaY) > dragThreshold) {
                        isDragging = true
                    }
                    
                    if (isDragging) {
                        // Calculate new position
                        layoutParams.x = initialX + deltaX.toInt()
                        layoutParams.y = initialY + deltaY.toInt()
                        
                        // Update view position
                        windowManager.updateViewLayout(floatingContainer, layoutParams)
                    }
                    true
                }
                MotionEvent.ACTION_UP -> {
                    // Reset drag state
                    isDragging = false
                    true
                }
                else -> false
            }
        }
    }

    private fun startForegroundWithNotification() {
        createNotificationChannel()
        
        // Intent to open main app when notification is tapped
        val notificationIntent = Intent(this, MainActivity::class.java)
        val pendingIntent = PendingIntent.getActivity(
            this, 0, notificationIntent,
            PendingIntent.FLAG_IMMUTABLE
        )
        
        // Close action - stops the floating window service
        val closeIntent = Intent(this, FloatingWindowService::class.java).apply {
            action = ACTION_CLOSE
        }
        val closePendingIntent = PendingIntent.getService(
            this, 1, closeIntent,
            PendingIntent.FLAG_IMMUTABLE
        )
        
        // Minimize action - hides the floating window temporarily
        val minimizeIntent = Intent(this, FloatingWindowService::class.java).apply {
            action = ACTION_MINIMIZE
        }
        val minimizePendingIntent = PendingIntent.getService(
            this, 2, minimizeIntent,
            PendingIntent.FLAG_IMMUTABLE
        )
        
        val notification = NotificationCompat.Builder(this, CHANNEL_ID)
            .setContentTitle("Recording Active")
            .setContentText("Tap to manage")
            .setSmallIcon(android.R.drawable.ic_menu_camera)
            .setColor(Color.parseColor("#00D87E"))  // Accent green
            .setContentIntent(pendingIntent)
            .setOngoing(true)
            .setPriority(NotificationCompat.PRIORITY_LOW)
            // Action buttons
            .addAction(
                android.R.drawable.ic_menu_close_clear_cancel,
                "Close",
                closePendingIntent
            )
            .addAction(
                android.R.drawable.ic_menu_view,
                "Minimize",
                minimizePendingIntent
            )
            .build()
        
        startForeground(NOTIFICATION_ID, notification)
        Log.d(TAG, "Foreground notification started")
    }

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                CHANNEL_ID,
                "Floating Window Service",
                NotificationManager.IMPORTANCE_LOW
            ).apply {
                description = "Shows when floating recording controls are active"
                setShowBadge(false)
                // Set light color to accent green
                lightColor = Color.parseColor("#00D87E")
            }
            
            val manager = getSystemService(NotificationManager::class.java)
            manager?.createNotificationChannel(channel)
        }
    }

    // =========================================================================
    // ANIMATION HELPERS
    // =========================================================================
    
    /**
     * Animates a button with a brief scale-down effect for tactile feedback.
     */
    private fun animateTapFeedback(view: View, onComplete: () -> Unit) {
        val scaleDown = AnimatorSet().apply {
            playTogether(
                ObjectAnimator.ofFloat(view, "scaleX", 1f, 0.92f),
                ObjectAnimator.ofFloat(view, "scaleY", 1f, 0.92f)
            )
            duration = TAP_ANIMATION_DURATION
            interpolator = AccelerateDecelerateInterpolator()
        }
        
        val scaleUp = AnimatorSet().apply {
            playTogether(
                ObjectAnimator.ofFloat(view, "scaleX", 0.92f, 1f),
                ObjectAnimator.ofFloat(view, "scaleY", 0.92f, 1f)
            )
            duration = TAP_ANIMATION_DURATION
            interpolator = AccelerateDecelerateInterpolator()
        }
        
        scaleDown.addListener(object : AnimatorListenerAdapter() {
            override fun onAnimationEnd(animation: Animator) {
                scaleUp.start()
            }
        })
        
        scaleUp.addListener(object : AnimatorListenerAdapter() {
            override fun onAnimationEnd(animation: Animator) {
                onComplete()
            }
        })
        
        scaleDown.start()
    }
    
    /**
     * Starts a pulsing opacity animation on the REC button.
     */
    private fun startPulseAnimation() {
        pulseAnimator?.cancel()
        
        pulseAnimator = ObjectAnimator.ofFloat(recButton, "alpha", 1f, 0.6f, 1f).apply {
            duration = PULSE_ANIMATION_DURATION
            repeatCount = ValueAnimator.INFINITE
            repeatMode = ValueAnimator.RESTART
            interpolator = AccelerateDecelerateInterpolator()
            start()
        }
    }
    
    /**
     * Stops the pulsing animation on the REC button.
     */
    private fun stopPulseAnimation() {
        pulseAnimator?.cancel()
        pulseAnimator = null
        recButton.alpha = 1f
    }
    
    /**
     * Updates button colors based on recording state.
     */
    private fun updateButtonStates() {
        if (isRecording) {
            // REC is active - show pulsing, enable STOP
            recButton.background = createCircularBackground(ACCENT_GREEN)
            stopButton.background = createCircularBackground(WARNING_RED)
            stopButton.isEnabled = true
            stopButton.alpha = 1f
        } else {
            // Not recording - REC is ready, STOP is dimmed
            recButton.background = createCircularBackground(ACCENT_GREEN)
            recButton.alpha = 1f
            stopButton.background = createCircularBackground(INACTIVE_GRAY)
            stopButton.isEnabled = false
            stopButton.alpha = 0.5f
        }
    }
    
    /**
     * Sends an event to Flutter via method channel.
     */
    private fun sendEventToFlutter(eventName: String) {
        Log.d(TAG, "Sending event to Flutter: $eventName")
        methodChannel?.invokeMethod("onFloatingButtonTapped", eventName)
    }

    // =========================================================================
    // BUTTON CLICK HANDLERS
    // =========================================================================
    
    private fun onRecButtonClick() {
        Log.d(TAG, "REC button clicked")
        
        // Animate tap feedback
        animateTapFeedback(recButton) {
            if (!isRecording) {
                // Start recording
                isRecording = true
                updateButtonStates()
                startPulseAnimation()
                
                // Send event to Flutter
                sendEventToFlutter("REC_TAPPED")
                methodChannel?.invokeMethod("startRecording", null)
            }
        }
    }

    private fun onStopButtonClick() {
        Log.d(TAG, "Stop button clicked")
        
        // Only respond if recording is active
        if (!isRecording) return
        
        // Animate tap feedback
        animateTapFeedback(stopButton) {
            // Stop recording
            isRecording = false
            stopPulseAnimation()
            updateButtonStates()
            
            // Send event to Flutter
            sendEventToFlutter("STOP_TAPPED")
            methodChannel?.invokeMethod("stopRecording", null)
        }
    }

    private fun onCloseButtonClick() {
        Log.d(TAG, "Close button clicked")
        
        // Animate tap feedback
        animateTapFeedback(closeButton) {
            // Send event to Flutter
            sendEventToFlutter("CLOSE_TAPPED")
            
            // Stop any recording
            if (isRecording) {
                methodChannel?.invokeMethod("stopRecording", null)
            }
            
            // Stop service and remove floating window
            stopSelf()
        }
    }
}

