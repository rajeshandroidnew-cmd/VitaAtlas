import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';
import 'package:web/web.dart' as web;
import '../models/family_models.dart';

String get currentPlatformName => 'Windows / Web';

Future<String> exportPdfBytes({
  required Uint8List bytes,
  required String fileName,
  bool shareAfterSave = true,
}) async {
  _triggerBrowserDownload(bytes, fileName, 'application/pdf');
  return 'Downloaded $fileName to your Downloads folder!';
}

Future<String> exportSyncFile({
  required String jsonContent,
  required String fileName,
  bool shareAfterSave = true,
}) async {
  final bytes = Uint8List.fromList(utf8.encode(jsonContent));
  _triggerBrowserDownload(bytes, fileName, 'application/json');
  return 'Downloaded Sync Backup $fileName to your Downloads folder!';
}

void _triggerBrowserDownload(
  Uint8List bytes,
  String fileName,
  String mimeType,
) {
  final blob = web.Blob(
    <JSAny>[bytes.toJS].toJS,
    web.BlobPropertyBag(type: mimeType),
  );
  final url = web.URL.createObjectURL(blob);
  final anchor = web.HTMLAnchorElement()
    ..href = url
    ..download = fileName
    ..style.display = 'none';
  web.document.body?.append(anchor);
  anchor.click();
  anchor.remove();
  web.URL.revokeObjectURL(url);
}

Future<String?> pickSyncFileContent() {
  final completer = Completer<String?>();
  final input = web.HTMLInputElement()
    ..type = 'file'
    ..accept = '.vitaatlas,.json,application/json,text/plain';

  input.onchange = ((web.Event _) {
    final files = input.files;
    if (files == null || files.length == 0) {
      if (!completer.isCompleted) completer.complete(null);
      return;
    }
    final file = files.item(0);
    if (file == null) {
      if (!completer.isCompleted) completer.complete(null);
      return;
    }
    final reader = web.FileReader();
    reader.onload = ((web.Event _) {
      final result = reader.result;
      if (!completer.isCompleted) {
        completer.complete(result?.dartify()?.toString());
      }
    }).toJS;
    reader.onerror = ((web.Event _) {
      if (!completer.isCompleted) completer.complete(null);
    }).toJS;
    reader.readAsText(file);
  }).toJS;

  input.addEventListener(
    'cancel',
    ((web.Event _) {
      if (!completer.isCompleted) completer.complete(null);
    }).toJS,
  );

  input.click();
  return completer.future;
}

Future<bool> requestNotificationPermission() async {
  try {
    final perm = await web.Notification.requestPermission().toDart;
    return perm.toDart == 'granted';
  } catch (_) {
    return true;
  }
}

Future<void> syncDailyReminders(List<HealthReminder> reminders) async {
  // Stored locally in browser/app storage.
}

Future<String> sendTestNotification({
  required String title,
  required String body,
}) async {
  try {
    final perm = await web.Notification.requestPermission().toDart;
    if (perm.toDart == 'granted') {
      web.Notification(
        title,
        web.NotificationOptions(body: body),
      );
      return 'Desktop notification sent!';
    }
  } catch (_) {}
  return 'Reminder preview: $title — $body';
}
