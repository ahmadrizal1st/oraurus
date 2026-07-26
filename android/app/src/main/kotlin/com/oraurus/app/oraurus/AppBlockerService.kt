package com.oraurus.app.oraurus

import android.app.Service
import android.content.Intent
import android.graphics.PixelFormat
import android.os.Build
import android.os.IBinder
import android.provider.Settings
import android.view.Gravity
import android.view.LayoutInflater
import android.view.View
import android.view.WindowManager
import android.widget.Button
import android.widget.TextView
import android.app.usage.UsageStatsManager
import android.app.usage.UsageEvents
import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.EventChannel

class AppBlockerService : Service() {

    private var blockedPackages: Set<String> = emptySet()
    private var isStrictMode = false
    private var sessionActive = false

    private val handler = Handler(Looper.getMainLooper())
    private var pollingJob: Runnable? = null
    private var lastForegroundPackage: String? = null

    private var overlayView: View? = null
    private var overlayParams: WindowManager.LayoutParams? = null

    companion object {
        var eventSink: EventChannel.EventSink? = null
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            "START_BLOCKING" -> {
                blockedPackages = intent.getStringArrayListExtra("blocked_packages")?.toSet() ?: emptySet()
                isStrictMode = intent.getBooleanExtra("is_strict_mode", false)
                sessionActive = true
                startPolling()
            }
            "STOP_BLOCKING" -> {
                sessionActive = false
                stopPolling()
                hideOverlay()
            }
            "DISMISS_OVERLAY" -> {
                hideOverlay()
            }
        }
        return START_STICKY
    }

    private fun startPolling() {
        pollingJob?.let { handler.removeCallbacks(it) }
        pollingJob = object : Runnable {
            override fun run() {
                if (!sessionActive) return
                checkForegroundApp()
                handler.postDelayed(this, 1500L)
            }
        }
        handler.post(pollingJob!!)
    }

    private fun stopPolling() {
        pollingJob?.let { handler.removeCallbacks(it) }
        pollingJob = null
    }

    private fun checkForegroundApp() {
        val usageStatsManager = getSystemService(USAGE_STATS_SERVICE) as UsageStatsManager
        val endTime = System.currentTimeMillis()
        val startTime = endTime - 2000

        val usageEvents = usageStatsManager.queryEvents(startTime, endTime)
        var currentPackage: String? = null

        while (usageEvents.hasNextEvent()) {
            val event = UsageEvents.Event()
            usageEvents.getNextEvent(event)
            if (event.eventType == UsageEvents.Event.MOVE_TO_FOREGROUND) {
                currentPackage = event.packageName
            }
        }

        currentPackage?.let { pkg ->
            if (pkg != packageName && pkg != lastForegroundPackage && blockedPackages.contains(pkg)) {
                lastForegroundPackage = pkg

                // Send event to Flutter via EventChannel
                try {
                    val eventData = mapOf(
                        "event" to "blocked_app_opened",
                        "packageOrDomain" to pkg,
                        "appName" to pkg,
                        "timestamp" to (System.currentTimeMillis() / 1000).toDouble()
                    )
                    // EventChannel.Sink di Flutter expects a simple structure
                    // Package name is used as a proxy for app name here
                    val args = HashMap<String, Any>()
                    args["event"] = "blocked_app_opened"
                    args["packageOrDomain"] = pkg
                    args["appName"] = pkg
                    args["timestamp"] = System.currentTimeMillis() / 1000.0
                    eventSink?.success(args)
                } catch (e: Exception) {
                    e.printStackTrace()
                }

                showOverlay(pkg)
            }
            lastForegroundPackage = pkg
        }
    }

    private fun showOverlay(packageName: String) {
        if (overlayView != null) return
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M &&
            !Settings.canDrawOverlays(this)) return

        val wm = getSystemService(WINDOW_SERVICE) as WindowManager

        overlayParams = WindowManager.LayoutParams(
            WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.MATCH_PARENT,
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O)
                WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
            else
                WindowManager.LayoutParams.TYPE_PHONE,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                    WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL or
                    WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON,
            PixelFormat.TRANSLUCENT
        ).apply {
            gravity = Gravity.CENTER
        }

        overlayView = LayoutInflater.from(this).inflate(R.layout.overlay_blocked_app, null)
        overlayView?.findViewById<TextView>(R.id.tv_app_name)?.text = packageName
        overlayView?.findViewById<Button>(R.id.btn_dismiss)?.setOnClickListener {
            // handled via MethodChannel when Flutter calls reportBypass()
        }

        try {
            wm.addView(overlayView, overlayParams)
        } catch (e: Exception) {
            e.printStackTrace()
        }
    }

    private fun hideOverlay() {
        overlayView?.let {
            try {
                val wm = getSystemService(WINDOW_SERVICE) as WindowManager
                wm.removeView(it)
            } catch (e: Exception) {
                e.printStackTrace()
            }
        }
        overlayView = null
        overlayParams = null
    }

    fun onBypassReported() {
        hideOverlay()
        lastForegroundPackage = null
    }
}
