package com.rapidmart.rapidmart_delivery

import android.Manifest
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import androidx.core.content.ContextCompat
import androidx.work.ExistingPeriodicWorkPolicy
import androidx.work.PeriodicWorkRequestBuilder
import androidx.work.WorkManager
import androidx.work.Worker
import androidx.work.WorkerParameters
import java.util.concurrent.TimeUnit

/**
 * Online watchdog (Dart side: lib/core/device/rider_watchdog.dart).
 *
 * While the rider is online the Flutter app keeps a location foreground
 * service and heartbeats every `heartbeat_seconds`; each heartbeat that goes
 * through calls [beat]. If the OS kills the process both stop silently. A
 * periodic WorkManager check (and [RiderWatchdogReceiver] after a reboot or
 * an app update) compares the last beat with the "online" flag and, when the
 * app has gone quiet, posts a notification whose tap reopens the app — which
 * restarts the service, because the rider is still online server-side.
 * Android doesn't allow a backgrounded app to start a location foreground
 * service by itself, so the tap is the restart.
 */
object RiderWatchdog {
    private const val PREFS = "rider_watchdog"
    private const val KEY_ONLINE = "online"
    private const val KEY_BEAT = "last_beat"
    private const val KEY_HEARTBEAT = "heartbeat_seconds"
    private const val KEY_TITLE = "title"
    private const val KEY_BODY = "body"
    private const val KEY_CHANNEL = "channel_name"
    private const val WORK = "rider_online_watchdog"
    private const val CHANNEL_ID = "rider_watchdog"

    /** Matches NotificationIds.watchdog in Dart. */
    const val NOTIFICATION_ID = 0x5257

    private fun prefs(context: Context) =
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

    fun setOnline(
        context: Context,
        online: Boolean,
        heartbeatSeconds: Int,
        title: String?,
        body: String?,
        channelName: String?,
    ) {
        val editor = prefs(context).edit()
            .putBoolean(KEY_ONLINE, online)
            .putInt(KEY_HEARTBEAT, heartbeatSeconds.coerceIn(15, 300))
            .putLong(KEY_BEAT, System.currentTimeMillis())
        if (title != null) editor.putString(KEY_TITLE, title)
        if (body != null) editor.putString(KEY_BODY, body)
        if (channelName != null) editor.putString(KEY_CHANNEL, channelName)
        editor.apply()
        val work = WorkManager.getInstance(context)
        if (online) {
            work.enqueueUniquePeriodicWork(
                WORK,
                ExistingPeriodicWorkPolicy.KEEP,
                PeriodicWorkRequestBuilder<RiderWatchdogWorker>(15, TimeUnit.MINUTES).build(),
            )
        } else {
            work.cancelUniqueWork(WORK)
        }
        clearNotice(context)
    }

    fun beat(context: Context) {
        prefs(context).edit().putLong(KEY_BEAT, System.currentTimeMillis()).apply()
        clearNotice(context)
    }

    /** Whether the rider is online but the app stopped beating. */
    fun isStale(context: Context, now: Long = System.currentTimeMillis()): Boolean {
        val p = prefs(context)
        if (!p.getBoolean(KEY_ONLINE, false)) return false
        val heartbeat = p.getInt(KEY_HEARTBEAT, 60).toLong()
        // A few missed beats (Doze batches network) before calling it dead.
        val grace = maxOf(heartbeat * 3, 300L) * 1000L
        return now - p.getLong(KEY_BEAT, 0L) > grace
    }

    fun check(context: Context, force: Boolean = false) {
        if (!prefs(context).getBoolean(KEY_ONLINE, false)) return
        if (force || isStale(context)) notifyStale(context)
    }

    private fun clearNotice(context: Context) {
        NotificationManagerCompat.from(context).cancel(NOTIFICATION_ID)
    }

    private fun notifyStale(context: Context) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU &&
            ContextCompat.checkSelfPermission(context, Manifest.permission.POST_NOTIFICATIONS) !=
            PackageManager.PERMISSION_GRANTED
        ) {
            return
        }
        val p = prefs(context)
        val title = p.getString(KEY_TITLE, null) ?: "You're still online"
        val body = p.getString(KEY_BODY, null) ?: "The app was closed. Tap to keep getting jobs."
        val manager = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
            manager.getNotificationChannel(CHANNEL_ID) == null
        ) {
            manager.createNotificationChannel(
                NotificationChannel(
                    CHANNEL_ID,
                    p.getString(KEY_CHANNEL, null) ?: "Online status",
                    NotificationManager.IMPORTANCE_HIGH,
                ),
            )
        }
        val launch = context.packageManager.getLaunchIntentForPackage(context.packageName)
            ?.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP)
            ?: return
        val flags = PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        val notification = NotificationCompat.Builder(context, CHANNEL_ID)
            .setSmallIcon(context.applicationInfo.icon)
            .setContentTitle(title)
            .setContentText(body)
            .setStyle(NotificationCompat.BigTextStyle().bigText(body))
            .setPriority(NotificationCompat.PRIORITY_HIGH)
            .setCategory(NotificationCompat.CATEGORY_REMINDER)
            .setAutoCancel(true)
            .setContentIntent(PendingIntent.getActivity(context, NOTIFICATION_ID, launch, flags))
            .build()
        try {
            NotificationManagerCompat.from(context).notify(NOTIFICATION_ID, notification)
        } catch (_: SecurityException) {
        }
    }
}

/** The periodic check. */
class RiderWatchdogWorker(context: Context, params: WorkerParameters) : Worker(context, params) {
    override fun doWork(): Result {
        RiderWatchdog.check(applicationContext)
        return Result.success()
    }
}

/**
 * After a reboot (or an app update, which kills the process) an online
 * rider's app is certainly not running: say so straight away.
 */
class RiderWatchdogReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        when (intent.action) {
            Intent.ACTION_BOOT_COMPLETED,
            Intent.ACTION_MY_PACKAGE_REPLACED,
            -> RiderWatchdog.check(context, force = true)
        }
    }
}
