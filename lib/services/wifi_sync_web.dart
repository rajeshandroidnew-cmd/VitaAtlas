import 'sync_service.dart';
import 'wifi_sync_service.dart';

bool get isWifiSyncSupported => false;

Future<WifiSyncHostHandle> startWifiSyncHost({
  required String platformName,
  required HostSyncHandler onSyncRequest,
  void Function(String eventLog)? onLog,
}) async {
  throw UnsupportedError(
    'Direct Wi-Fi Host is available in the native Android APK and native Windows Setup app. Use Sync File or Sync Code here.',
  );
}

Future<WifiSyncTransferResult> syncWithWifiHost({
  required String rawAddress,
  required String pin,
  required WifiSyncDirection direction,
  required VitaSyncPayload localPayload,
}) async {
  throw UnsupportedError(
    'Direct Wi-Fi Sync requires the native Android or native Windows Setup app. Use Sync File or Sync Code here.',
  );
}
