import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr/qr.dart';
import '../services/platform_bridge.dart';
import '../services/sync_service.dart';
import '../services/wifi_sync_service.dart';
import '../state/atlas_controller.dart';
import '../theme/vita_theme.dart';

class SyncHubTab extends StatefulWidget {
  const SyncHubTab({super.key, required this.controller});
  final AtlasController controller;

  @override
  State<SyncHubTab> createState() => _SyncHubTabState();
}

class _SyncHubTabState extends State<SyncHubTab> {
  SyncMergeMode _fileCodeMode = SyncMergeMode.merge;
  WifiSyncDirection _wifiDirection = WifiSyncDirection.twoWayMerge;
  bool _wifiHostTab = true;

  WifiSyncHostHandle? _hostHandle;
  final List<String> _hostLogs = <String>[];
  bool _busyWifi = false;
  bool _busyFile = false;

  final _hostAddrCtrl = TextEditingController();
  final _pinCtrl = TextEditingController();
  final _syncCodeCtrl = TextEditingController();

  @override
  void dispose() {
    _hostHandle?.stop();
    _hostAddrCtrl.dispose();
    _pinCtrl.dispose();
    _syncCodeCtrl.dispose();
    super.dispose();
  }

  void _showSnack(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? VitaTheme.alertRed : null,
      ),
    );
  }

  Future<void> _toggleWifiHost() async {
    if (_hostHandle != null) {
      await _hostHandle!.stop();
      setState(() {
        _hostHandle = null;
        _hostLogs.insert(0, 'Wi-Fi Sync host stopped.');
      });
      return;
    }

    setState(() => _busyWifi = true);
    try {
      final handle = await WifiSyncService.startHost(
        platformName: PlatformBridge.currentPlatformName,
        onLog: (msg) {
          if (!mounted) return;
          setState(() => _hostLogs.insert(0, msg));
        },
        onSyncRequest: ({
          required String direction,
          VitaSyncPayload? incomingPayload,
        }) async {
          if (direction == WifiSyncDirection.pullFromHost.wireValue) {
            return widget.controller.buildSyncPayload();
          }
          if (incomingPayload != null) {
            // Safely preserve existing profiles & logs on host during both two-way and push syncs
            await widget.controller.applyIncomingSyncPayload(
              incomingPayload,
              mode: SyncMergeMode.merge,
            );
          }
          return widget.controller.buildSyncPayload();
        },
      );
      if (mounted) {
        setState(() => _hostHandle = handle);
      }
    } catch (e) {
      _showSnack('Unable to start Wi-Fi host: $e', isError: true);
    } finally {
      if (mounted) setState(() => _busyWifi = false);
    }
  }

  Future<void> _connectAndSyncWifi() async {
    setState(() => _busyWifi = true);
    try {
      final local = widget.controller.buildSyncPayload();
      final res = await WifiSyncService.syncWithHost(
        rawAddress: _hostAddrCtrl.text,
        pin: _pinCtrl.text,
        direction: _wifiDirection,
        localPayload: local,
      );

      if (_wifiDirection != WifiSyncDirection.pushToHost &&
          res.receivedPayload != null) {
        final mode = _wifiDirection == WifiSyncDirection.pullFromHost
            ? SyncMergeMode.replace
            : SyncMergeMode.merge;
        final merged = await widget.controller.applyIncomingSyncPayload(
          res.receivedPayload!,
          mode: mode,
        );
        _showSnack('${res.message} ${merged.summaryText}');
      } else {
        await widget.controller.recordManualSyncNote(
          'Pushed to ${_hostAddrCtrl.text.trim()} over Wi-Fi',
        );
        _showSnack('Successfully pushed your VitaAtlas data to the host device!');
      }
    } catch (e) {
      _showSnack(e.toString().replaceFirst('FormatException: ', ''),
          isError: true);
    } finally {
      if (mounted) setState(() => _busyWifi = false);
    }
  }

  Future<void> _exportSyncFile() async {
    setState(() => _busyFile = true);
    try {
      final msg = await widget.controller.exportSyncBackupFile();
      _showSnack(msg);
    } catch (e) {
      _showSnack('Export failed: $e', isError: true);
    } finally {
      if (mounted) setState(() => _busyFile = false);
    }
  }

  Future<void> _importSyncFile() async {
    setState(() => _busyFile = true);
    try {
      final result = await widget.controller.importSyncBackupFile(
        mode: _fileCodeMode,
      );
      if (result == null) {
        _showSnack('No sync file selected.');
      } else {
        _showSnack(result.summaryText);
      }
    } catch (e) {
      _showSnack(e.toString().replaceFirst('FormatException: ', ''),
          isError: true);
    } finally {
      if (mounted) setState(() => _busyFile = false);
    }
  }

  Future<void> _copySyncCode() async {
    final code = widget.controller.generateCompactSyncCode();
    await Clipboard.setData(ClipboardData(text: code));
    _showSnack(
      'VitaAtlas Sync Code copied (${code.length} chars)! Paste it on your other device.',
    );
  }

  Future<void> _importSyncCode() async {
    try {
      final res = await widget.controller.importSyncData(
        _syncCodeCtrl.text,
        mode: _fileCodeMode,
      );
      _syncCodeCtrl.clear();
      _showSnack(res.summaryText);
    } catch (e) {
      _showSnack(e.toString().replaceFirst('FormatException: ', ''),
          isError: true);
    }
  }

  String _formatLastSync(DateTime? dt) {
    if (dt == null) return 'Not synced yet';
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final h = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final m = dt.minute.toString().padLeft(2, '0');
    final ampm = dt.hour >= 12 ? 'PM' : 'AM';
    return '${months[dt.month - 1]} ${dt.day}, $h:$m $ampm';
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scheme = Theme.of(context).colorScheme;
    final totalLogs = controller.familyMembers
        .fold<int>(0, (sum, m) => sum + m.healthLogs.length);
    final totalRems = controller.familyMembers
        .fold<int>(0, (sum, m) => sum + m.reminders.length);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 36),
      children: [
        // Top Sync Overview Banner
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [const Color(0xFF0E3A4A), const Color(0xFF1A2444)]
                  : [const Color(0xFF0D7377), const Color(0xFF3730A3)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.sync_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Android <-> Windows Sync',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          'This device: ${PlatformBridge.currentPlatformName} • 100% Private (no cloud account required)',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 11.8,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  _SyncBadge(
                    icon: Icons.people_rounded,
                    label: '${controller.familyMembers.length} Family Profile(s)',
                  ),
                  _SyncBadge(
                    icon: Icons.monitor_heart_outlined,
                    label: '$totalLogs Health Log(s)',
                  ),
                  _SyncBadge(
                    icon: Icons.notifications_outlined,
                    label: '$totalRems Reminder(s)',
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                'Last sync: ${_formatLastSync(controller.lastSyncedAt)}'
                '${controller.lastSyncSummary.isNotEmpty ? ' • ${controller.lastSyncSummary}' : ''}',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.90),
                  fontSize: 11.8,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // METHOD 1: Instant Direct Wi-Fi Sync (Same Network LAN)
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.wifi_tethering_rounded,
                        color: VitaTheme.primaryTeal, size: 21),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '1. Direct Wi-Fi Sync (Phone <-> Windows)',
                        style: TextStyle(
                          fontSize: 15.2,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Transfer profiles, health logs, hydration, bookmarks & reminders directly over your home Wi-Fi with a 6-digit PIN.',
                  style: TextStyle(
                    fontSize: 12.2,
                    color: scheme.onSurface.withValues(alpha: 0.70),
                  ),
                ),
                const SizedBox(height: 12),
                if (!WifiSyncService.isSupported)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: VitaTheme.exerciseAmber.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Direct LAN Wi-Fi Sync runs on the Native Windows Setup app (VitaAtlas-Windows-Setup.exe) and Android APK. Use Sync Backup File or Sync Code right below!',
                      style: TextStyle(fontSize: 12.2, fontWeight: FontWeight.w600),
                    ),
                  )
                else ...[
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(
                        value: true,
                        icon: Icon(Icons.router_rounded, size: 17),
                        label: Text('Host This Device'),
                      ),
                      ButtonSegment(
                        value: false,
                        icon: Icon(Icons.phonelink_rounded, size: 17),
                        label: Text('Connect to Host'),
                      ),
                    ],
                    selected: {_wifiHostTab},
                    onSelectionChanged: (s) =>
                        setState(() => _wifiHostTab = s.first),
                  ),
                  const SizedBox(height: 12),
                  if (_wifiHostTab) ...[
                    if (_hostHandle == null)
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: _busyWifi ? null : _toggleWifiHost,
                          icon: const Icon(Icons.wifi_rounded),
                          label: const Text('Start Wi-Fi Sync Host'),
                        ),
                      )
                    else ...[
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: VitaTheme.primaryTeal
                              .withValues(alpha: isDark ? 0.18 : 0.08),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: VitaTheme.primaryTeal.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: _SimpleQrCode(
                                    data: _hostHandle!.info.qrPairingUri,
                                    size: 98,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'HOST ACTIVE ON WI-FI',
                                        style: TextStyle(
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w900,
                                          color: VitaTheme.fruitGreen,
                                          letterSpacing: 0.5,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      const Text(
                                        'Host Address (IP:Port):',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      SelectableText(
                                        _hostHandle!.info.primaryAddress,
                                        style: const TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.w900,
                                          color: VitaTheme.primaryTeal,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      const Text(
                                        '6-Digit Security PIN:',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      SelectableText(
                                        _hostHandle!.info.pin,
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: 3,
                                          color: VitaTheme.medicineIndigo,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            if (_hostHandle!.info.addresses.length > 1) ...[
                              const SizedBox(height: 8),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Other local IPs: ${_hostHandle!.info.addresses.skip(1).map((ip) => '$ip:${_hostHandle!.info.port}').join(', ')}',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: scheme.onSurface.withValues(alpha: 0.65),
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () async {
                                      await Clipboard.setData(
                                        ClipboardData(
                                          text: _hostHandle!.info.qrPairingUri,
                                        ),
                                      );
                                      _showSnack('Pairing address & PIN copied!');
                                    },
                                    icon: const Icon(Icons.copy_rounded, size: 16),
                                    label: const Text('Copy Pairing Info'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                FilledButton.tonalIcon(
                                  style: FilledButton.styleFrom(
                                    foregroundColor: VitaTheme.alertRed,
                                  ),
                                  onPressed: _toggleWifiHost,
                                  icon: const Icon(Icons.stop_circle_outlined,
                                      size: 17),
                                  label: const Text('Stop Host'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                    if (_hostLogs.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      ..._hostLogs.take(3).map(
                            (l) => Padding(
                              padding: const EdgeInsets.only(bottom: 3),
                              child: Text(
                                '• $l',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color:
                                      scheme.onSurface.withValues(alpha: 0.72),
                                ),
                              ),
                            ),
                          ),
                    ],
                  ] else ...[
                    TextField(
                      controller: _hostAddrCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Host IP:Port (or paste pairing link)',
                        hintText: 'e.g. 192.168.1.25:48721',
                        prefixIcon: Icon(Icons.lan_rounded),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _pinCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: '6-Digit PIN shown on other device',
                        hintText: 'e.g. 482915',
                        prefixIcon: Icon(Icons.pin_rounded),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Sync Direction',
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: WifiSyncDirection.values.map((dir) {
                        return ChoiceChip(
                          visualDensity: VisualDensity.compact,
                          label: Text(dir.label,
                              style: const TextStyle(fontSize: 11.5)),
                          selected: _wifiDirection == dir,
                          onSelected: (_) =>
                              setState(() => _wifiDirection = dir),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _busyWifi ? null : _connectAndSyncWifi,
                        icon: _busyWifi
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.sync_rounded),
                        label: Text(
                          _busyWifi ? 'Syncing…' : 'Sync Now Over Wi-Fi',
                        ),
                      ),
                    ),
                  ],
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Import Behavior Selector for File & Code Sync
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Import Mode (for Sync File & Sync Code below)',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                SegmentedButton<SyncMergeMode>(
                  segments: const [
                    ButtonSegment(
                      value: SyncMergeMode.merge,
                      icon: Icon(Icons.merge_rounded, size: 16),
                      label: Text('Smart Merge (Keep Both)'),
                    ),
                    ButtonSegment(
                      value: SyncMergeMode.replace,
                      icon: Icon(Icons.swap_horiz_rounded, size: 16),
                      label: Text('Replace All'),
                    ),
                  ],
                  selected: {_fileCodeMode},
                  onSelectionChanged: (s) =>
                      setState(() => _fileCodeMode = s.first),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // METHOD 2: Portable Sync Backup File (.vitaatlas)
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.folder_copy_rounded,
                        color: VitaTheme.medicineIndigo, size: 20),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '2. Sync Backup File (.vitaatlas)',
                        style: TextStyle(
                          fontSize: 15.2,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Export a portable .vitaatlas file to Google Drive, Quick Share, WhatsApp, or USB — then import it on Windows or Android.',
                  style: TextStyle(
                    fontSize: 12.2,
                    color: scheme.onSurface.withValues(alpha: 0.70),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: VitaTheme.medicineIndigo,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: _busyFile ? null : _exportSyncFile,
                        icon: const Icon(Icons.upload_file_rounded, size: 18),
                        label: const Text('Export Sync File'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _busyFile ? null : _importSyncFile,
                        icon: const Icon(Icons.file_open_rounded, size: 18),
                        label: const Text('Import Sync File'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // METHOD 3: Instant Compressed Copy/Paste Sync Code (VITA1:...)
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.qr_code_2_rounded,
                        color: VitaTheme.fruitGreen, size: 21),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '3. Quick Copy / Paste Sync Code',
                        style: TextStyle(
                          fontSize: 15.2,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Copy a compact VITA1:... code on one device and paste it on the other via Phone Link, WhatsApp, Email, or Google Keep.',
                  style: TextStyle(
                    fontSize: 12.2,
                    color: scheme.onSurface.withValues(alpha: 0.70),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.tonalIcon(
                    onPressed: _copySyncCode,
                    icon: const Icon(Icons.copy_rounded, size: 18),
                    label: const Text('Copy My VitaAtlas Sync Code'),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _syncCodeCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Paste VITA1:... Sync Code from Other Device',
                    hintText: 'VITA1:H4sIAAAAAAAA...',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    OutlinedButton.icon(
                      onPressed: () async {
                        final data =
                            await Clipboard.getData(Clipboard.kTextPlain);
                        if (data?.text != null) {
                          setState(() => _syncCodeCtrl.text = data!.text!);
                        }
                      },
                      icon: const Icon(Icons.paste_rounded, size: 17),
                      label: const Text('Paste'),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: VitaTheme.fruitGreen,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: _importSyncCode,
                        icon: const Icon(Icons.download_done_rounded, size: 18),
                        label: const Text('Apply Sync Code'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SyncBadge extends StatelessWidget {
  const _SyncBadge({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SimpleQrCode extends StatelessWidget {
  const _SimpleQrCode({required this.data, required this.size});
  final String data;
  final double size;

  @override
  Widget build(BuildContext context) {
    final qr = QrCode.fromData(
      data: data,
      errorCorrectLevel: QrErrorCorrectLevel.M,
    );
    final qrImage = QrImage(qr);
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _QrPainter(qrImage),
      ),
    );
  }
}

class _QrPainter extends CustomPainter {
  const _QrPainter(this.qrImage);
  final QrImage qrImage;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF0F172A);
    final count = qrImage.moduleCount;
    final cell = size.width / count;
    for (int r = 0; r < count; r++) {
      for (int c = 0; c < count; c++) {
        if (qrImage.isDark(r, c)) {
          canvas.drawRect(
            Rect.fromLTWH(c * cell, r * cell, cell + 0.35, cell + 0.35),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _QrPainter oldDelegate) =>
      oldDelegate.qrImage != qrImage;
}
