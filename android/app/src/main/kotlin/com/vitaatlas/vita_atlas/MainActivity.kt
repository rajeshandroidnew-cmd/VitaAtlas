package com.vitaatlas.vita_atlas

import android.Manifest
import android.app.Activity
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
        private const val REQ_PICK_SYNC_FILE = 4411
    }

    private var pendingPermResult: MethodChannel.Result? = null
    private var pendingPickFileResult: MethodChannel.Result? = null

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
                            val savedInfo = saveFileToDownloads(
                                bytes = bytes,
                                fileName = fileName,
                                mimeType = "application/pdf",
                                shareAfterSave = shareAfterSave,
                                shareSubject = "VitaAtlas Doctor-Visit Health Report",
                                chooserTitle = "Share or Open PDF Report"
                            )
                            result.success(savedInfo)
                        } catch (e: Exception) {
                            result.error("PDF_ERR", e.message, null)
                        }
                    }

                    "saveAndShareSyncFile" -> {
                        val bytes = call.argument<ByteArray>("bytes")
                        val fileName = call.argument<String>("fileName") ?: "VitaAtlas_Sync.vitaatlas"
                        val shareAfterSave = call.argument<Boolean>("shareAfterSave") ?: true
                        if (bytes == null) {
                            result.error("NO_BYTES", "Sync bytes missing", null)
                            return@setMethodCallHandler
                        }
                        try {
                            val savedInfo = saveFileToDownloads(
                                bytes = bytes,
                                fileName = fileName,
                                mimeType = "application/json",
                                shareAfterSave = shareAfterSave,
                                shareSubject = "VitaAtlas Sync Backup File",
                                chooserTitle = "Send Sync File to Windows / Drive / Quick Share"
                            )
                            result.success(savedInfo)
                        } catch (e: Exception) {
                            result.error("SYNC_FILE_ERR", e.message, null)
                        }
                    }

                    "pickSyncFile" -> {
                        if (pendingPickFileResult != null) {
                            result.error("BUSY", "File picker already open", null)
                            return@setMethodCallHandler
                        }
                        pendingPickFileResult = result
                        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
                            addCategory(Intent.CATEGORY_OPENABLE)
                            type = "*/*"
                        }
                        @Suppress("DEPRECATION")
                        startActivityForResult(intent, REQ_PICK_SYNC_FILE)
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

    @Suppress("DEPRECATION")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode == REQ_PICK_SYNC_FILE) {
            val pending = pendingPickFileResult
            pendingPickFileResult = null
            if (pending == null) return
            if (resultCode != Activity.RESULT_OK || data?.data == null) {
                pending.success(null)
                return
            }
            try {
                val uri = data.data!!
                val text = contentResolver.openInputStream(uri)?.use { stream ->
                    stream.readBytes().toString(Charsets.UTF_8)
                }
                pending.success(text)
            } catch (e: Exception) {
                pending.error("READ_ERR", e.message, null)
            }
        }
    }

    private fun saveFileToDownloads(
        bytes: ByteArray,
        fileName: String,
        mimeType: String,
        shareAfterSave: Boolean,
        shareSubject: String,
        chooserTitle: String
    ): String {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val values = ContentValues().apply {
                put(MediaStore.Downloads.DISPLAY_NAME, fileName)
                put(MediaStore.Downloads.MIME_TYPE, mimeType)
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
                    type = mimeType
                    putExtra(Intent.EXTRA_STREAM, uri)
                    putExtra(Intent.EXTRA_SUBJECT, shareSubject)
                    addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                }
                startActivity(Intent.createChooser(shareIntent, chooserTitle))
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
