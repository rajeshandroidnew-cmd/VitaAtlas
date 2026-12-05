package com.vitaatlas.vita_atlas

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build
import org.json.JSONArray
import java.util.Calendar

class BootReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action == Intent.ACTION_BOOT_COMPLETED) {
            rescheduleStoredReminders(context)
        }
    }

    companion object {
        const val PREFS_NAME = "vita_atlas_native_reminders"
        const val KEY_REMINDERS_JSON = "reminders_json"
        const val KEY_ACTIVE_IDS = "active_ids"

        fun scheduleAll(context: Context, remindersJson: String) {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager

            // Cancel previously scheduled alarms first
            val oldIds = prefs.getStringSet(KEY_ACTIVE_IDS, emptySet()) ?: emptySet()
            for (idStr in oldIds) {
                val reqCode = idStr.toIntOrNull() ?: continue
                cancelAlarm(context, alarmManager, reqCode)
            }

            val newIds = mutableSetOf<String>()
            val arr = JSONArray(remindersJson)
            for (i in 0 until arr.length()) {
                val obj = arr.getJSONObject(i)
                if (!obj.optBoolean("enabled", false)) continue
                val reqCode = obj.optInt("id", 2000 + i)
                val title = obj.optString("title", "VitaAtlas Reminder")
                val body = obj.optString("body", "Time for your daily health habit.")
                val hour = obj.optInt("hour", 9)
                val minute = obj.optInt("minute", 0)

                scheduleDailyAlarm(context, alarmManager, reqCode, title, body, hour, minute)
                newIds.add(reqCode.toString())
            }

            prefs.edit()
                .putString(KEY_REMINDERS_JSON, remindersJson)
                .putStringSet(KEY_ACTIVE_IDS, newIds)
                .apply()
        }

        fun rescheduleStoredReminders(context: Context) {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val json = prefs.getString(KEY_REMINDERS_JSON, null) ?: return
            try {
                scheduleAll(context, json)
            } catch (_: Exception) {
            }
        }

        private fun cancelAlarm(context: Context, alarmManager: AlarmManager, reqCode: Int) {
            val intent = Intent(context, ReminderReceiver::class.java)
            val flags = PendingIntent.FLAG_NO_CREATE or
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) PendingIntent.FLAG_IMMUTABLE else 0
            val existing = PendingIntent.getBroadcast(context, reqCode, intent, flags)
            if (existing != null) {
                alarmManager.cancel(existing)
                existing.cancel()
            }
        }

        private fun scheduleDailyAlarm(
            context: Context,
            alarmManager: AlarmManager,
            reqCode: Int,
            title: String,
            body: String,
            hour: Int,
            minute: Int
        ) {
            val cal = Calendar.getInstance().apply {
                set(Calendar.HOUR_OF_DAY, hour.coerceIn(0, 23))
                set(Calendar.MINUTE, minute.coerceIn(0, 59))
                set(Calendar.SECOND, 0)
                set(Calendar.MILLISECOND, 0)
                if (timeInMillis <= System.currentTimeMillis()) {
                    add(Calendar.DAY_OF_YEAR, 1)
                }
            }

            val intent = Intent(context, ReminderReceiver::class.java).apply {
                putExtra(ReminderReceiver.EXTRA_ID, reqCode)
                putExtra(ReminderReceiver.EXTRA_TITLE, title)
                putExtra(ReminderReceiver.EXTRA_BODY, body)
            }
            val flags = PendingIntent.FLAG_UPDATE_CURRENT or
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) PendingIntent.FLAG_IMMUTABLE else 0
            val pi = PendingIntent.getBroadcast(context, reqCode, intent, flags)

            alarmManager.setInexactRepeating(
                AlarmManager.RTC_WAKEUP,
                cal.timeInMillis,
                AlarmManager.INTERVAL_DAY,
                pi
            )
        }
    }
}
