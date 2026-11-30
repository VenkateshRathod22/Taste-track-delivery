package com.app.tracks2

import android.annotation.SuppressLint
import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.PowerManager
import android.provider.Settings
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import com.rapidmart.rapidmart_delivery.RiderWatchdog

/**
 * Device checks the rider needs before going online (see
 * lib/core/device/device_readiness.dart): battery-optimisation exemption,
 * so the online foreground service and heartbeat survive Doze; the job-alert
 * channel's state (a muted or blocked `rider_jobs` channel means silent
 * offers); full-screen offers (Android 14+ can revoke them); shortcuts to
 * the matching settings. Also the online watchdog ([RiderWatchdog]) and the
 * lock-screen behaviour of an offer launched from its full-screen alert.
 */
class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        applyOfferLaunch(intent)
        super.onCreate(savedInstanceState)
    }

    override fun onNewIntent(intent: Intent) {
        applyOfferLaunch(intent)
        super.onNewIntent(intent)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "isIgnoringBatteryOptimizations" -> result.success(isIgnoringBatteryOptimizations())
                "requestIgnoreBatteryOptimizations" -> result.success(requestIgnoreBatteryOptimizations())
                "openBatterySettings" -> result.success(launch(Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS)))
                "openNotificationSettings" -> result.success(openNotificationSettings())
                "jobsChannelStatus" -> result.success(channelStatus(call.argument<String>("channel") ?: JOBS_CHANNEL))
                "openChannelSettings" -> result.success(openChannelSettings(call.argument<String>("channel") ?: JOBS_CHANNEL))
                "canUseFullScreenIntent" -> result.success(canUseFullScreenIntent())
                "openFullScreenIntentSettings" -> result.success(openFullScreenIntentSettings())
                "setShowOverLockScreen" -> {
                    setShowOverLockScreen(call.argument<Boolean>("show") ?: false)
                    result.success(null)
                }
                "watchdogSetOnline" -> {
                    RiderWatchdog.setOnline(
                        applicationContext,
                        call.argument<Boolean>("online") ?: false,
                        call.argument<Int>("heartbeatSeconds") ?: 60,
                        call.argument<String>("title"),
                        call.argument<String>("body"),
                        call.argument<String>("channelName"),
                    )
                    result.success(null)
                }
                "watchdogBeat" -> {
                    RiderWatchdog.beat(applicationContext)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    /**
     * An offer's full-screen alert (or its Accept / Decline) opened the app:
     * show it over the lock screen and turn the screen on, like a call. Only
     * for offer launches (payload marker `"lock":"1"`); the request screen
     * turns it off again when it closes.
     */
    private fun applyOfferLaunch(intent: Intent?) {
        val action = intent?.action ?: return
        if (action != "SELECT_NOTIFICATION" && action != "SELECT_FOREGROUND_NOTIFICATION") return
        val payload = intent.getStringExtra("payload") ?: return
        if (payload.contains("\"lock\":\"1\"")) setShowOverLockScreen(true)
    }

    private fun setShowOverLockScreen(show: Boolean) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
            setShowWhenLocked(show)
            setTurnScreenOn(show)
        } else {
            @Suppress("DEPRECATION")
            val flags = WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
                WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON
            if (show) window.addFlags(flags) else window.clearFlags(flags)
        }
    }

    private fun isIgnoringBatteryOptimizations(): Boolean {
        val power = getSystemService(Context.POWER_SERVICE) as? PowerManager ?: return true
        return power.isIgnoringBatteryOptimizations(packageName)
    }

    // Allowed for apps whose core job needs it (a rider waiting for jobs with
    // the screen off); the user still confirms in the system dialog.
    @SuppressLint("BatteryLife")
    private fun requestIgnoreBatteryOptimizations(): Boolean {
        if (isIgnoringBatteryOptimizations()) return true
        val direct = Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS, Uri.parse("package:$packageName"))
        return launch(direct) || launch(Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS))
    }

    private fun openNotificationSettings(): Boolean {
        val intent = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
        } else {
            Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:$packageName"))
        }
        return launch(intent) || launch(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:$packageName")))
    }

    /**
     * `ok`, `muted` (no sound / below heads-up importance), `blocked` (the
     * channel or all notifications off) or `unknown` (not created yet, or
     * Android < 8 where there are no channels).
     */
    private fun channelStatus(channelId: String): String {
        val manager = getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager ?: return "unknown"
        if (!manager.areNotificationsEnabled()) return "blocked"
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return "ok"
        val channel = manager.getNotificationChannel(channelId) ?: return "unknown"
        return when {
            channel.importance == NotificationManager.IMPORTANCE_NONE -> "blocked"
            channel.importance < NotificationManager.IMPORTANCE_HIGH || channel.sound == null -> "muted"
            else -> "ok"
        }
    }

    private fun openChannelSettings(channelId: String): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val intent = Intent(Settings.ACTION_CHANNEL_NOTIFICATION_SETTINGS)
                .putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
                .putExtra(Settings.EXTRA_CHANNEL_ID, channelId)
            if (launch(intent)) return true
        }
        return openNotificationSettings()
    }

    private fun canUseFullScreenIntent(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.UPSIDE_DOWN_CAKE) return true
        val manager = getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager ?: return true
        return manager.canUseFullScreenIntent()
    }

    private fun openFullScreenIntentSettings(): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            val intent = Intent(Settings.ACTION_MANAGE_APP_USE_FULL_SCREEN_INTENT, Uri.parse("package:$packageName"))
            if (launch(intent)) return true
        }
        return openNotificationSettings()
    }

    private fun launch(intent: Intent): Boolean = try {
        startActivity(intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
        true
    } catch (e: Exception) {
        false
    }

    companion object {
        private const val CHANNEL = "rapidmart/rider_device"
        private const val JOBS_CHANNEL = "rider_jobs"
    }
}
