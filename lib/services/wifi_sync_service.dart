import 'sync_service.dart';
import 'wifi_sync_io.dart'
    if (dart.library.js_interop) 'wifi_sync_web.dart' as impl;

enum WifiSyncDirection {
  twoWayMerge('two_way', 'Two-Way Smart Merge'),
  pullFromHost('pull', 'Pull from Host -> This Device'),
  pushToHost('push', 'Push This Device -> Host');

  const WifiSyncDirection(this.wireValue, this.label);
  final String wireValue;
  final String label;
}

class WifiHostSessionInfo {
  const WifiHostSessionInfo({
    required this.addresses,
    required this.port,
    required this.pin,
  });

  final List<String> addresses;
  final int port;
  final String pin;

  String get primaryAddress =>
      addresses.isNotEmpty ? '${addresses.first}:$port' : '127.0.0.1:$port';

  String get qrPairingUri => 'vita-wifi://$primaryAddress?pin=$pin';
}

class WifiSyncTransferResult {
  const WifiSyncTransferResult({
    required this.message,
    this.receivedPayload,
  });

  final String message;
  final VitaSyncPayload? receivedPayload;
}

typedef HostSyncHandler = Future<VitaSyncPayload> Function({
  required String direction,
  VitaSyncPayload? incomingPayload,
});

abstract class WifiSyncHostHandle {
  WifiHostSessionInfo get info;
  Future<void> stop();
}

class WifiSyncService {
  static bool get isSupported => impl.isWifiSyncSupported;

  static Future<WifiSyncHostHandle> startHost({
    required String platformName,
    required HostSyncHandler onSyncRequest,
    void Function(String eventLog)? onLog,
  }) =>
      impl.startWifiSyncHost(
        platformName: platformName,
        onSyncRequest: onSyncRequest,
        onLog: onLog,
      );

  static Future<WifiSyncTransferResult> syncWithHost({
    required String rawAddress,
    required String pin,
    required WifiSyncDirection direction,
    required VitaSyncPayload localPayload,
  }) =>
      impl.syncWithWifiHost(
        rawAddress: rawAddress,
        pin: pin,
        direction: direction,
        localPayload: localPayload,
      );
}
