import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'sync_service.dart';
import 'wifi_sync_service.dart';

bool get isWifiSyncSupported => true;

class _IoWifiSyncHostHandle implements WifiSyncHostHandle {
  _IoWifiSyncHostHandle(this._server, this.info);

  final HttpServer _server;
  @override
  final WifiHostSessionInfo info;

  @override
  Future<void> stop() async {
    await _server.close(force: true);
  }
}

Future<List<String>> _discoverLanIpv4Addresses() async {
  final ips = <String>[];
  try {
    final interfaces = await NetworkInterface.list(
      type: InternetAddressType.IPv4,
      includeLoopback: false,
      includeLinkLocal: false,
    );
    for (final iface in interfaces) {
      for (final addr in iface.addresses) {
        final ip = addr.address;
        if (!addr.isLoopback && !ip.startsWith('169.254.')) {
          ips.add(ip);
        }
      }
    }
  } catch (_) {}

  // Prioritize typical home Wi-Fi subnets (192.168.*, then 10.*, then 172.*)
  int rank(String ip) {
    if (ip.startsWith('192.168.')) return 0;
    if (ip.startsWith('10.')) return 1;
    if (ip.startsWith('172.')) return 2;
    return 3;
  }

  ips.sort((a, b) => rank(a).compareTo(rank(b)));
  if (ips.isEmpty) ips.add('127.0.0.1');
  return ips;
}

Future<WifiSyncHostHandle> startWifiSyncHost({
  required String platformName,
  required HostSyncHandler onSyncRequest,
  void Function(String eventLog)? onLog,
}) async {
  final server = await HttpServer.bind(InternetAddress.anyIPv4, 0);
  final ips = await _discoverLanIpv4Addresses();
  final rng = Random.secure();
  final pin = (100000 + rng.nextInt(900000)).toString();
  final info = WifiHostSessionInfo(
    addresses: ips,
    port: server.port,
    pin: pin,
  );

  onLog?.call('Wi-Fi Sync ready at ${info.primaryAddress} (PIN: $pin)');

  server.listen((HttpRequest req) async {
    req.response.headers.set('Content-Type', 'application/json; charset=utf-8');
    try {
      if (req.method == 'GET' && req.uri.path == '/health') {
        req.response.statusCode = HttpStatus.ok;
        req.response.write(
          jsonEncode({
            'app': 'VitaAtlas',
            'version': '1.3.0',
            'platform': platformName,
          }),
        );
        await req.response.close();
        return;
      }

      if (req.method == 'POST' && req.uri.path == '/sync') {
        final sentPin = req.headers.value('x-vitaatlas-pin')?.trim() ?? '';
        if (sentPin != pin) {
          onLog?.call('Rejected unauthorized sync attempt (wrong PIN).');
          req.response.statusCode = HttpStatus.unauthorized;
          req.response.write(
            jsonEncode({'error': 'Incorrect 6-digit Sync PIN.'}),
          );
          await req.response.close();
          return;
        }

        final bodyStr = await utf8.decoder.bind(req).join();
        final decoded = jsonDecode(bodyStr);
        if (decoded is! Map<String, dynamic>) {
          req.response.statusCode = HttpStatus.badRequest;
          req.response.write(jsonEncode({'error': 'Invalid sync request body.'}));
          await req.response.close();
          return;
        }

        final direction = (decoded['direction'] as String?) ?? 'two_way';
        VitaSyncPayload? incoming;
        if (decoded['payload'] is Map<String, dynamic>) {
          incoming = VitaSyncPayload.fromJson(
            decoded['payload'] as Map<String, dynamic>,
          );
        }

        final resultPayload = await onSyncRequest(
          direction: direction,
          incomingPayload: incoming,
        );

        onLog?.call(
          'Synced ($direction) with ${incoming?.sourcePlatform ?? 'peer device'}!',
        );

        req.response.statusCode = HttpStatus.ok;
        req.response.write(
          jsonEncode({
            'ok': true,
            'platform': platformName,
            'payload': resultPayload.toJson(),
          }),
        );
        await req.response.close();
        return;
      }

      req.response.statusCode = HttpStatus.notFound;
      req.response.write(jsonEncode({'error': 'Not found'}));
      await req.response.close();
    } catch (e) {
      try {
        req.response.statusCode = HttpStatus.internalServerError;
        req.response.write(jsonEncode({'error': e.toString()}));
        await req.response.close();
      } catch (_) {}
    }
  });

  return _IoWifiSyncHostHandle(server, info);
}

Future<WifiSyncTransferResult> syncWithWifiHost({
  required String rawAddress,
  required String pin,
  required WifiSyncDirection direction,
  required VitaSyncPayload localPayload,
}) async {
  var addr = rawAddress.trim();
  var resolvedPin = pin.trim();

  // Support pasting full QR pairing URI: vita-wifi://192.168.1.5:48211?pin=123456
  if (addr.startsWith('vita-wifi://')) {
    final parsed = Uri.tryParse(addr);
    if (parsed != null && parsed.host.isNotEmpty) {
      addr = parsed.hasPort ? '${parsed.host}:${parsed.port}' : parsed.host;
      final qpPin = parsed.queryParameters['pin'];
      if (qpPin != null && qpPin.isNotEmpty && resolvedPin.isEmpty) {
        resolvedPin = qpPin;
      }
    }
  }

  addr = addr.replaceFirst(RegExp(r'^https?://'), '').replaceAll('/', '');
  if (addr.isEmpty || !addr.contains(':')) {
    throw const FormatException(
      'Enter Host Address as IP:Port (for example, 192.168.1.25:48721).',
    );
  }
  if (resolvedPin.length < 4) {
    throw const FormatException('Enter the 6-digit PIN shown on the host device.');
  }

  final uri = Uri.parse('http://$addr/sync');
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);

  try {
    final req = await client.postUrl(uri).timeout(const Duration(seconds: 10));
    req.headers.set(HttpHeaders.contentTypeHeader, 'application/json; charset=utf-8');
    req.headers.set('x-vitaatlas-pin', resolvedPin);

    final reqBody = jsonEncode({
      'direction': direction.wireValue,
      'payload': direction == WifiSyncDirection.pullFromHost
          ? null
          : localPayload.toJson(),
    });
    req.add(utf8.encode(reqBody));

    final resp = await req.close().timeout(const Duration(seconds: 15));
    final respBody = await utf8.decoder.bind(resp).join();

    if (resp.statusCode == HttpStatus.unauthorized) {
      throw const FormatException('Incorrect 6-digit Sync PIN. Check the host screen.');
    }
    if (resp.statusCode != HttpStatus.ok) {
      throw FormatException('Host returned HTTP ${resp.statusCode}: $respBody');
    }

    final decoded = jsonDecode(respBody);
    if (decoded is! Map<String, dynamic> || decoded['payload'] is! Map<String, dynamic>) {
      throw const FormatException('Unexpected sync response from host device.');
    }

    final hostPlatform = (decoded['platform'] as String?) ?? 'Host Device';
    final returnedPayload = VitaSyncPayload.fromJson(
      decoded['payload'] as Map<String, dynamic>,
    );

    return WifiSyncTransferResult(
      message: 'Connected & synced with $hostPlatform!',
      receivedPayload: returnedPayload,
    );
  } on SocketException {
    throw const FormatException(
      'Could not reach host device. Make sure both devices are on the same Wi-Fi and the host screen is open.',
    );
  } on TimeoutException {
    throw const FormatException(
      'Connection timed out. Check the IP:Port and allow VitaAtlas through Windows Firewall if prompted.',
    );
  } finally {
    client.close(force: true);
  }
}
