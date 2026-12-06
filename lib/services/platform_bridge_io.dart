import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import '../models/family_models.dart';

const MethodChannel _channel = MethodChannel('com.vitaatlas.app/native');

String get currentPlatformName {
  if (Platform.isAndroid) return 'Android';
  if (Platform.isWindows) return 'Windows';
  if (Platform.isMacOS) return 'macOS';
  if (Platform.isLinux) return 'Linux';
  if (Platform.isIOS) return 'iOS';
  return 'Device';
}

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

  final home =
      Platform.environment['USERPROFILE'] ?? Platform.environment['HOME'] ?? '.';
  final downloadsDir = Directory('$home${Platform.pathSeparator}Downloads');
  final targetDir = downloadsDir.existsSync() ? downloadsDir : Directory.systemTemp;
  final outFile = File('${targetDir.path}${Platform.pathSeparator}$fileName');
  await outFile.writeAsBytes(bytes, flush: true);
  return 'Saved PDF to ${outFile.path}';
}

Future<String> exportSyncFile({
  required String jsonContent,
  required String fileName,
  bool shareAfterSave = true,
}) async {
  final bytes = Uint8List.fromList(utf8.encode(jsonContent));
  if (Platform.isAndroid) {
    try {
      final res = await _channel.invokeMethod<String>('saveAndShareSyncFile', {
        'bytes': bytes,
        'fileName': fileName,
        'shareAfterSave': shareAfterSave,
      });
      return res ?? 'Saved $fileName';
    } on MissingPluginException {
      return 'Sync file ready (${bytes.length} bytes)';
    }
  }

  final home =
      Platform.environment['USERPROFILE'] ?? Platform.environment['HOME'] ?? '.';
  final downloadsDir = Directory('$home${Platform.pathSeparator}Downloads');
  final targetDir = downloadsDir.existsSync() ? downloadsDir : Directory.systemTemp;
  final outFile = File('${targetDir.path}${Platform.pathSeparator}$fileName');
  await outFile.writeAsBytes(bytes, flush: true);
  return 'Saved Sync Backup to ${outFile.path}';
}

Future<String?> pickSyncFileContent() async {
  if (Platform.isAndroid) {
    try {
      return await _channel.invokeMethod<String>('pickSyncFile');
    } on MissingPluginException {
      return null;
    }
  }

  if (Platform.isWindows) {
    // Launch native Windows OpenFileDialog cleanly without extra C++ plugin dependencies
    const psScript = r'''
Add-Type -AssemblyName System.Windows.Forms
$dlg = New-Object System.Windows.Forms.OpenFileDialog
$dlg.Title = "Select VitaAtlas Sync Backup File"
$dlg.Filter = "VitaAtlas Sync Files (*.vitaatlas;*.json)|*.vitaatlas;*.json|All Files (*.*)|*.*"
$dl = Join-Path $env:USERPROFILE "Downloads"
if (Test-Path $dl) { $dlg.InitialDirectory = $dl }
if ($dlg.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
  [Console]::Out.Write($dlg.FileName)
}
''';
    final res = await Process.run(
      'powershell',
      ['-NoProfile', '-NonInteractive', '-STA', '-Command', psScript],
    );
    final chosenPath = (res.stdout as String).trim();
    if (chosenPath.isEmpty) return null;
    final file = File(chosenPath);
    if (!file.existsSync()) return null;
    return file.readAsString();
  }

  return null;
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
