import 'dart:typed_data';
import '../models/family_models.dart';
import 'platform_bridge_io.dart'
    if (dart.library.js_interop) 'platform_bridge_web.dart' as impl;

class PlatformBridge {
  static String get currentPlatformName => impl.currentPlatformName;

  static Future<String> exportPdfBytes({
    required Uint8List bytes,
    required String fileName,
    bool shareAfterSave = true,
  }) =>
      impl.exportPdfBytes(
        bytes: bytes,
        fileName: fileName,
        shareAfterSave: shareAfterSave,
      );

  static Future<String> exportSyncFile({
    required String jsonContent,
    required String fileName,
    bool shareAfterSave = true,
  }) =>
      impl.exportSyncFile(
        jsonContent: jsonContent,
        fileName: fileName,
        shareAfterSave: shareAfterSave,
      );

  static Future<String?> pickSyncFileContent() => impl.pickSyncFileContent();

  static Future<bool> requestNotificationPermission() =>
      impl.requestNotificationPermission();

  static Future<void> syncDailyReminders(List<HealthReminder> reminders) =>
      impl.syncDailyReminders(reminders);

  static Future<String> sendTestNotification({
    required String title,
    required String body,
  }) =>
      impl.sendTestNotification(title: title, body: body);
}
