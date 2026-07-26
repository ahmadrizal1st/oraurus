package com.oraurus.app.oraurus

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import android.app.NotificationManager

class NotificationBlockerService : NotificationListenerService() {

    private var isBlocking = false
    private val blockedPackages = mutableSetOf<String>()
    private val snoozedNotifications = mutableMapOf<String, StatusBarNotification>()
    private var broadcastReceiver: BroadcastReceiver? = null

    override fun onCreate() {
        super.onCreate()
        registerBroadcastReceiver()
    }

    override fun onDestroy() {
        super.onDestroy()
        broadcastReceiver?.let { unregisterReceiver(it) }
    }

    private fun registerBroadcastReceiver() {
        broadcastReceiver = object : BroadcastReceiver() {
            override fun onReceive(context: Context, intent: Intent) {
                when (intent.action) {
                    "com.oraurus.app.BLOCK_NOTIFICATIONS" -> {
                        val packages = intent.getStringArrayListExtra("blocked_packages") ?: return
                        startBlocking(packages.toSet())
                    }
                    "com.oraurus.app.UNBLOCK_NOTIFICATIONS" -> {
                        stopBlocking()
                    }
                }
            }
        }
        val filter = IntentFilter().apply {
            addAction("com.oraurus.app.BLOCK_NOTIFICATIONS")
            addAction("com.oraurus.app.UNBLOCK_NOTIFICATIONS")
        }
        registerReceiver(broadcastReceiver, filter, RECEIVER_NOT_EXPORTED)
    }

    private fun startBlocking(packages: Set<String>) {
        isBlocking = true
        blockedPackages.clear()
        blockedPackages.addAll(packages)
    }

    private fun stopBlocking() {
        isBlocking = false
        blockedPackages.clear()
        snoozedNotifications.values.forEach { notification ->
            try {
                val manager = getSystemService(NOTIFICATION_SERVICE) as NotificationManager
                manager.notify(notification.tag ?: "blocked", notification.id, notification.notification)
            } catch (e: Exception) {
                e.printStackTrace()
            }
        }
        snoozedNotifications.clear()
    }

    override fun onNotificationPosted(sbn: StatusBarNotification) {
        if (!isBlocking) return
        val packageName = sbn.packageName

        if (blockedPackages.contains(packageName)) {
            snoozedNotifications["${packageName}:${sbn.id}"] = sbn
            cancelNotification(sbn.key)
        }
    }

    override fun onNotificationRemoved(sbn: StatusBarNotification) {
        snoozedNotifications.remove("${sbn.packageName}:${sbn.id}")
    }

    override fun onListenerConnected() {
        super.onListenerConnected()
    }

    override fun onListenerDisconnected() {
        super.onListenerDisconnected()
    }
}
