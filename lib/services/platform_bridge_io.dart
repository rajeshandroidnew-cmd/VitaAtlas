import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import '../models/family_models.dart';

const MethodChannel _channel = MethodChannel('com.vitaatlas.app/native');

Future<String> exportPdfBytes({
  required Uint8List bytes,
  required String fileName,
  bool shareAfterSave = true,
}) async {
  if (Platform.isAndroid) {
    try {
      final res = await _channel.invokeMethod<String>('saveAndSharePdf', {
        'bytes': bytes,
        'fileName': fileName,
        'shareAfterSave': shareAfterSave,
      });
      return res ?? 'Saved $fileName';
    } on MissingPluginException {
      return 'PDF generated (${bytes.length} bytes)';
    }
  }

  // Native Desktop (Windows / Linux / macOS) fallback: save into Downloads or temp
  final home =
      Platform.environment['USERPROFILE'] ?? Platform.environment['HOME'] ?? '.';
  final downloadsDir = Directory('$home${Platform.pathSeparator}Downloads');
  final targetDir = downloadsDir.existsSync() ? downloadsDir : Directory.systemTemp;
  final outFile = File('${targetDir.path}${Platform.pathSeparator}$fileName');
  await outFile.writeAsBytes(bytes, flush: true);
  return 'Saved PDF to ${outFile.path}';
}

Future<bool> requestNotificationPermission() async {
  if (!Platform.isAndroid) return true;
  try {
    final granted =
        await _channel.invokeMethod<bool>('requestNotificationPermission');
    return granted ?? true;
  } on MissingPluginException {
    return true;
  }
}

Future<void> syncDailyReminders(List<HealthReminder> reminders) async {
  if (!Platform.isAndroid) return;
  try {
    final payload = jsonEncode(
      reminders
          .map(
            (r) => {
              'id': r.id,
              'title': r.title,
              'body': r.body,
              'hour': r.hour,
              'minute': r.minute,
              'enabled': r.enabled,
            },
          )
          .toList(),
    );
    await _channel.invokeMethod<bool>('syncReminders', {
      'remindersJson': payload,
    });
  } on MissingPluginException {
    // No-op during unit/widget tests
  }
}

Future<String> sendTestNotification({
  required String title,
  required String body,
}) async {
  if (Platform.isAndroid) {
    try {
      await _channel.invokeMethod<bool>('showTestNotification', {
        'title': title,
        'body': body,
      });
      return 'Test notification sent to your Android notification shade!';
    } on MissingPluginException {
      return 'Notification preview: $title';
    }
  }
  return 'Desktop reminder active: $title — $body';
}
