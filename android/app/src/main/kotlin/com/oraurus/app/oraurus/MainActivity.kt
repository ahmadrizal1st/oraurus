package com.oraurus.app.oraurus

import android.content.ComponentName
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import android.os.PowerManager
import android.provider.Settings
import android.service.notification.NotificationListenerService
import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.EventChannel
import android.app.usage.UsageStatsManager

class MainActivity : FlutterActivity() {

    private val CHANNEL = "com.oraurus.app/blocking"
    private val EVENT_CHANNEL = "com.oraurus.app/blocking/events"

    private var appBlockerService: AppBlockerService? = null
    private var notificationBlockerService: NotificationBlockerService? = null
    private var eventSink: EventChannel.EventSink? = null

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Method channel for Flutter → Native calls
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "startBlocking" -> {
                    val blockedPackages = call.argument<List<String>>("blockedPackages") ?: emptyList()
                    val isStrictMode = call.argument<Boolean>("isStrictMode") ?: false
                    startBlocking(blockedPackages.toSet(), isStrictMode)
                    result.success(true)
                }
                "stopBlocking" -> {
                    stopBlocking()
                    result.success(true)
                }
                "isBlockingActive" -> {
                    result.success(appBlockerService != null)
                }
                "setNotificationBlocking" -> {
                    val enabled = call.argument<Boolean>("enabled") ?: false
                    val packages = call.argument<List<String>>("blockedPackages") ?: emptyList()
                    if (enabled) {
                        startNotificationBlocking(packages.toSet())
                    } else {
                        stopNotificationBlocking()
                    }
                    result.success(true)
                }
                "hasUsageStatsPermission" -> {
                    result.success(hasUsageStatsPermission())
                }
                "hasOverlayPermission" -> {
                    result.success(hasOverlayPermission())
                }
                "requestUsageStatsPermission" -> {
                    requestUsageStatsPermission()
                    result.success(true)
                }
                "requestOverlayPermission" -> {
                    requestOverlayPermission()
                    result.success(true)
                }
                "isIgnoringBatteryOptimizations" -> {
                    result.success(isIgnoringBatteryOptimizations())
                }
                "requestBatteryOptimizationExemption" -> {
                    requestBatteryOptimizationExemption()
                    result.success(true)
                }
                "reportBypass" -> {
                    appBlockerService?.onBypassReported()
                    result.success(true)
                }
                "getInstalledApps" -> {
                    val apps = packageManager.getInstalledApplications(PackageManager.GET_META_DATA)
                    val appList = apps.mapNotNull { app ->
                        if (app.enabled && (app.flags and android.content.pm.ApplicationInfo.FLAG_SYSTEM) == 0) {
                            mapOf(
                                "packageName" to app.packageName,
                                "appName" to packageManager.getApplicationLabel(app).toString()
                            )
                        } else null
                    }
                    result.success(appList)
                }
                else -> result.notImplemented()
            }
        }

        // Event channel for Native → Flutter communication
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, EVENT_CHANNEL).setStreamHandler(
            object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    eventSink = events
                    AppBlockerService.eventSink = events
                }

                override fun onCancel(arguments: Any?) {
                    eventSink = null
                    AppBlockerService.eventSink = null
                }
            }
        )
    }

    private fun startBlocking(packages: Set<String>, isStrictMode: Boolean) {
        val intent = Intent(this, AppBlockerService::class.java).apply {
            action = "START_BLOCKING"
            putStringArrayListExtra("blocked_packages", ArrayList(packages))
            putExtra("is_strict_mode", isStrictMode)
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            startForegroundService(intent)
        } else {
            startService(intent)
        }
    }

    private fun stopBlocking() {
        val intent = Intent(this, AppBlockerService::class.java).apply {
            action = "STOP_BLOCKING"
        }
        startService(intent)
    }

    private fun startNotificationBlocking(packages: Set<String>) {
        val intent = Intent(this, NotificationBlockerService::class.java)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            startForegroundService(intent)
        } else {
            startService(intent)
        }
        val broadcast = Intent("com.oraurus.app.BLOCK_NOTIFICATIONS").apply {
            putStringArrayListExtra("blocked_packages", ArrayList(packages))
        }
        sendBroadcast(broadcast)
    }

    private fun stopNotificationBlocking() {
        val broadcast = Intent("com.oraurus.app.UNBLOCK_NOTIFICATIONS")
        sendBroadcast(broadcast)
    }

    private fun requestUsageStatsPermission() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
            val intent = Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS)
            startActivity(intent)
        }
    }

    private fun requestOverlayPermission() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            if (!Settings.canDrawOverlays(this)) {
                val intent = Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION, 
                    android.net.Uri.parse("package:$packageName"))
                startActivity(intent)
            }
        }
    }

    private fun hasUsageStatsPermission(): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
            try {
                val usm = getSystemService(UsageStatsManager::class.java)
                val currentTime = System.currentTimeMillis()
                val stats = usm.queryUsageStats(
                    UsageStatsManager.INTERVAL_DAILY,
                    currentTime - 1000 * 60 * 60,
                    currentTime
                )
                stats != null && stats.isNotEmpty()
            } catch (e: SecurityException) {
                false
            }
        } else true
    }

    private fun hasOverlayPermission(): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            Settings.canDrawOverlays(this)
        } else true
    }

    private fun isIgnoringBatteryOptimizations(): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            val pm = getSystemService(PowerManager::class.java)
            return pm.isIgnoringBatteryOptimizations(packageName)
        }
        return true
    }

    private fun requestBatteryOptimizationExemption() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            val intent = Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS).apply {
                data = android.net.Uri.parse("package:$packageName")
            }
            startActivity(intent)
        }
    }

    override fun onDestroy() {
        super.onDestroy()
        stopBlocking()
        stopNotificationBlocking()
    }
}
