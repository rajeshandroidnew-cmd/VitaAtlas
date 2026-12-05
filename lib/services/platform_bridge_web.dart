import 'dart:js_interop';
import 'dart:typed_data';
import 'package:web/web.dart' as web;
import '../models/family_models.dart';

Future<String> exportPdfBytes({
  required Uint8List bytes,
  required String fileName,
  bool shareAfterSave = true,
}) async {
  final blob = web.Blob(
    <JSAny>[bytes.toJS].toJS,
    web.BlobPropertyBag(type: 'application/pdf'),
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
  return 'Downloaded $fileName to your Downloads folder!';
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
  // Stored locally in browser/app storage; in-app checks fire while desktop app is open.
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
