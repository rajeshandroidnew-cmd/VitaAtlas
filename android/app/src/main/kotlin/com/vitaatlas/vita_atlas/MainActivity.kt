package com.vitaatlas.vita_atlas

import android.Manifest
import android.content.ContentValues
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.provider.MediaStore
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileOutputStream

class MainActivity : FlutterActivity() {
    companion object {
        private const val CHANNEL = "com.vitaatlas.app/native"
        private const val REQ_POST_NOTIFICATIONS = 4410
    }

    private var pendingPermResult: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        ReminderReceiver.ensureChannel(this)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "requestNotificationPermission" -> {
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                            if (checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) ==
                                PackageManager.PERMISSION_GRANTED
                            ) {
                                result.success(true)
                            } else {
                                pendingPermResult = result
                                requestPermissions(
                                    arrayOf(Manifest.permission.POST_NOTIFICATIONS),
                                    REQ_POST_NOTIFICATIONS
                                )
                            }
                        } else {
                            result.success(true)
                        }
                    }

                    "syncReminders" -> {
                        val json = call.argument<String>("remindersJson") ?: "[]"
                        try {
                            BootReceiver.scheduleAll(this, json)
                            result.success(true)
                        } catch (e: Exception) {
                            result.error("SYNC_ERR", e.message, null)
                        }
                    }

                    "showTestNotification" -> {
                        val title = call.argument<String>("title") ?: "VitaAtlas Reminder Test"
                        val body = call.argument<String>("body")
                            ?: "Notifications are active! You will receive your daily health reminders on time."
                        try {
                            ReminderReceiver.showNotification(this, 9999, title, body)
                            result.success(true)
                        } catch (e: Exception) {
                            result.error("NOTIFY_ERR", e.message, null)
                        }
                    }

                    "saveAndSharePdf" -> {
                        val bytes = call.argument<ByteArray>("bytes")
                        val fileName = call.argument<String>("fileName") ?: "VitaAtlas_Health_Report.pdf"
                        val shareAfterSave = call.argument<Boolean>("shareAfterSave") ?: true
                        if (bytes == null) {
                            result.error("NO_BYTES", "PDF bytes missing", null)
                            return@setMethodCallHandler
                        }
                        try {
                            val savedInfo = savePdfToDownloads(bytes, fileName, shareAfterSave)
                            result.success(savedInfo)
                        } catch (e: Exception) {
                            result.error("PDF_ERR", e.message, null)
                        }
                    }

                    else -> result.notImplemented()
                }
            }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == REQ_POST_NOTIFICATIONS) {
            val granted = grantResults.isNotEmpty() &&
                grantResults[0] == PackageManager.PERMISSION_GRANTED
            pendingPermResult?.success(granted)
            pendingPermResult = null
        }
    }

    private fun savePdfToDownloads(
        bytes: ByteArray,
        fileName: String,
        shareAfterSave: Boolean
    ): String {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val values = ContentValues().apply {
                put(MediaStore.Downloads.DISPLAY_NAME, fileName)
                put(MediaStore.Downloads.MIME_TYPE, "application/pdf")
                put(MediaStore.Downloads.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS + "/VitaAtlas")
                put(MediaStore.Downloads.IS_PENDING, 1)
            }
            val resolver = contentResolver
            val uri: Uri = resolver.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, values)
                ?: throw IllegalStateException("Unable to create Downloads entry")

            resolver.openOutputStream(uri)?.use { out ->
                out.write(bytes)
                out.flush()
            }
            values.clear()
            values.put(MediaStore.Downloads.IS_PENDING, 0)
            resolver.update(uri, values, null, null)

            if (shareAfterSave) {
                val shareIntent = Intent(Intent.ACTION_SEND).apply {
                    type = "application/pdf"
                    putExtra(Intent.EXTRA_STREAM, uri)
                    putExtra(Intent.EXTRA_SUBJECT, "VitaAtlas Doctor-Visit Health Report")
                    addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                }
                startActivity(Intent.createChooser(shareIntent, "Share or Open PDF Report"))
            }
            return "Saved to Downloads/VitaAtlas/$fileName"
        } else {
            val dir = getExternalFilesDir(Environment.DIRECTORY_DOCUMENTS) ?: filesDir
            val outFile = File(dir, fileName)
            FileOutputStream(outFile).use { it.write(bytes) }
            return "Saved to ${outFile.absolutePath}"
        }
    }
}
