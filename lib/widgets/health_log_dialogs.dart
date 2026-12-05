import 'dart:math' as math;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../models/health_profile.dart';
import '../state/atlas_controller.dart';
import '../theme/vita_theme.dart';

class HealthLogDialog extends StatefulWidget {
  const HealthLogDialog({
    super.key,
    required this.controller,
    required this.initialType,
  });

  final AtlasController controller;
  final HealthLogType initialType;

  static Future<void> show(
    BuildContext context, {
    required AtlasController controller,
    HealthLogType initialType = HealthLogType.bloodPressure,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => HealthLogDialog(
        controller: controller,
        initialType: initialType,
      ),
    );
  }

  @override
  State<HealthLogDialog> createState() => _HealthLogDialogState();
}

class _HealthLogDialogState extends State<HealthLogDialog> {
  late HealthLogType _type;
  final _primaryCtrl = TextEditingController();
  final _secondaryCtrl = TextEditingController();
  final _titleCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  String _severity = 'Mild';
  String _sugarTiming = 'Fasting';
  bool _weightInLbs = false;
  String? _selectedOrganId;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _type = widget.initialType;
    if (_type == HealthLogType.weight &&
        widget.controller.healthProfile.weightKg != null) {
      _primaryCtrl.text =
          widget.controller.healthProfile.weightKg!.toStringAsFixed(1);
    }
  }

  @override
  void dispose() {
    _primaryCtrl.dispose();
    _secondaryCtrl.dispose();
    _titleCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  String _classifyBp(double sys, double dia) {
    if (sys >= 180 || dia >= 120) return 'Crisis — Urgent Care';
    if (sys >= 140 || dia >= 90) return 'High (Stage 2)';
    if (sys >= 130 || dia >= 80) return 'High (Stage 1)';
    if (sys >= 120 && dia < 80) return 'Elevated';
    if (sys < 90 || dia < 60) return 'Low BP';
    return 'Normal';
  }

  String _classifyGlucose(double mgdl, String timing) {
    if (mgdl < 70) return 'Low (<70)';
    if (timing == 'Fasting') {
      if (mgdl < 100) return 'Normal Fasting';
      if (mgdl < 126) return 'Prediabetes Range';
      return 'High Fasting';
    }
    if (mgdl < 140) return 'Normal Post-Meal';
    if (mgdl < 200) return 'Elevated';
    return 'High Reading';
  }

  Future<void> _save() async {
    setState(() => _errorText = null);
    final notes = _notesCtrl.text.trim();
    final now = DateTime.now();
    final id = '${_type.name}_${now.microsecondsSinceEpoch}';

    switch (_type) {
      case HealthLogType.bloodPressure:
        final sys = double.tryParse(_primaryCtrl.text.trim());
        final dia = double.tryParse(_secondaryCtrl.text.trim());
        if (sys == null || dia == null || sys < 50 || sys > 280 || dia < 30 || dia > 180) {
          setState(() => _errorText = 'Enter valid Systolic (e.g. 120) and Diastolic (e.g. 80).');
          return;
        }
        await widget.controller.addHealthLog(
          HealthLogEntry(
            id: id,
            timestamp: now,
            type: _type,
            title: 'Blood Pressure',
            valuePrimary: sys,
            valueSecondary: dia,
            unit: 'mmHg',
            severity: _classifyBp(sys, dia),
            relatedOrganId: 'heart',
            notes: notes,
          ),
        );
        break;

      case HealthLogType.bloodSugar:
        final val = double.tryParse(_primaryCtrl.text.trim());
        if (val == null || val < 25 || val > 700) {
          setState(() => _errorText = 'Enter valid blood sugar in mg/dL (e.g. 95).');
          return;
        }
        await widget.controller.addHealthLog(
          HealthLogEntry(
            id: id,
            timestamp: now,
            type: _type,
            title: '$_sugarTiming Glucose',
            valuePrimary: val,
            unit: 'mg/dL',
            severity: _classifyGlucose(val, _sugarTiming),
            relatedOrganId: 'pancreas',
            notes: notes,
          ),
        );
        break;

      case HealthLogType.weight:
        final raw = double.tryParse(_primaryCtrl.text.trim());
        if (raw == null || raw < 15 || raw > 600) {
          setState(() => _errorText = 'Enter a valid weight.');
          return;
        }
        final kg = _weightInLbs ? (raw * 0.45359237) : raw;
        await widget.controller.addHealthLog(
          HealthLogEntry(
            id: id,
            timestamp: now,
            type: _type,
            title: 'Body Weight',
            valuePrimary: double.parse(kg.toStringAsFixed(1)),
            unit: 'kg',
            notes: notes,
          ),
        );
        break;

      case HealthLogType.heartRate:
        final bpm = double.tryParse(_primaryCtrl.text.trim());
        if (bpm == null || bpm < 30 || bpm > 230) {
          setState(() => _errorText = 'Enter a valid heart rate (30–230 bpm).');
          return;
        }
        final status = bpm < 60
            ? 'Low / Athletic'
            : (bpm <= 100 ? 'Normal Resting' : 'Elevated');
        await widget.controller.addHealthLog(
          HealthLogEntry(
            id: id,
            timestamp: now,
            type: _type,
            title: 'Resting Heart Rate',
            valuePrimary: bpm,
            unit: 'bpm',
            severity: status,
            relatedOrganId: 'heart',
            notes: notes,
          ),
        );
        break;

      case HealthLogType.symptom:
        final title = _titleCtrl.text.trim();
        if (title.isEmpty) {
          setState(() => _errorText = 'Describe the symptom or health observation.');
          return;
        }
        await widget.controller.addHealthLog(
          HealthLogEntry(
            id: id,
            timestamp: now,
            type: _type,
            title: title,
            severity: _severity,
            relatedOrganId: _selectedOrganId,
            notes: notes,
          ),
        );
        break;

      case HealthLogType.exercise:
        final title = _titleCtrl.text.trim().isEmpty
            ? 'Personal Exercise Session'
            : _titleCtrl.text.trim();
        final mins = double.tryParse(_primaryCtrl.text.trim()) ?? 20.0;
        await widget.controller.addHealthLog(
          HealthLogEntry(
            id: id,
            timestamp: now,
            type: _type,
            title: title,
            valuePrimary: mins,
            unit: 'min',
            severity: 'Completed',
            relatedOrganId: _selectedOrganId,
            notes: notes,
          ),
        );
        break;
    }

    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final activeOrgans = widget.controller.activeOrgans;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _type.color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(_type.icon, color: _type.color, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Record ${_type.label}',
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close_rounded),
          ),
        ],
      ),
      content: SizedBox(
        width: 400,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Type selector strip
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: HealthLogType.values.map((t) {
                  return ChoiceChip(
                    visualDensity: VisualDensity.compact,
                    label: Text(t.label, style: const TextStyle(fontSize: 11.5)),
                    selected: _type == t,
                    onSelected: (_) {
                      setState(() {
                        _type = t;
                        _errorText = null;
                        _primaryCtrl.clear();
                        _secondaryCtrl.clear();
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),

              if (_type == HealthLogType.bloodPressure) ...[
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _primaryCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Systolic (top)',
                          hintText: '120',
                          suffixText: 'mmHg',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _secondaryCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Diastolic (bottom)',
                          hintText: '80',
                          suffixText: 'mmHg',
                        ),
                      ),
                    ),
                  ],
                ),
              ] else if (_type == HealthLogType.bloodSugar) ...[
                Wrap(
                  spacing: 8,
                  children: ['Fasting', '2-Hr Post-Meal', 'Random'].map((t) {
                    return ChoiceChip(
                      label: Text(t),
                      selected: _sugarTiming == t,
                      onSelected: (_) => setState(() => _sugarTiming = t),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _primaryCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Blood Glucose',
                    hintText: 'e.g. 96',
                    suffixText: 'mg/dL',
                  ),
                ),
              ] else if (_type == HealthLogType.weight) ...[
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _primaryCtrl,
                        keyboardType:
                            const TextInputType.numberWithOptions(decimal: true),
                        decoration: InputDecoration(
                          labelText: 'Weight',
                          hintText: _weightInLbs ? 'e.g. 158' : 'e.g. 72.0',
                          suffixText: _weightInLbs ? 'lbs' : 'kg',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SegmentedButton<bool>(
                      segments: const [
                        ButtonSegment(value: false, label: Text('kg')),
                        ButtonSegment(value: true, label: Text('lbs')),
                      ],
                      selected: {_weightInLbs},
                      onSelectionChanged: (s) =>
                          setState(() => _weightInLbs = s.first),
                    ),
                  ],
                ),
              ] else if (_type == HealthLogType.heartRate) ...[
                TextField(
                  controller: _primaryCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Resting Pulse',
                    hintText: 'e.g. 68',
                    suffixText: 'bpm',
                  ),
                ),
              ] else if (_type == HealthLogType.symptom) ...[
                TextField(
                  controller: _titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Symptom or Condition Note',
                    hintText: 'e.g. Mild migraine, Acid reflux, Knee ache',
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Severity',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: ['Mild', 'Moderate', 'Severe'].map((s) {
                    return ChoiceChip(
                      label: Text(s),
                      selected: _severity == s,
                      onSelected: (_) => setState(() => _severity = s),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String?>(
                  initialValue: _selectedOrganId,
                  decoration: const InputDecoration(
                    labelText: 'Related Organ (optional)',
                  ),
                  items: [
                    const DropdownMenuItem<String?>(
                      value: null,
                      child: Text('General / Not specific'),
                    ),
                    ...activeOrgans.map(
                      (o) => DropdownMenuItem<String?>(
                        value: o.id,
                        child: Text(o.name),
                      ),
                    ),
                  ],
                  onChanged: (v) => setState(() => _selectedOrganId = v),
                ),
              ] else if (_type == HealthLogType.exercise) ...[
                TextField(
                  controller: _titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Exercise / Activity Name',
                    hintText: 'e.g. Morning Brisk Walk, Yoga, Wall Sits',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _primaryCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Duration',
                    hintText: '20',
                    suffixText: 'min',
                  ),
                ),
              ],

              const SizedBox(height: 10),
              TextField(
                controller: _notesCtrl,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Notes / Triggers (optional)',
                  hintText: 'e.g. After dinner, felt energized, took morning meds',
                ),
              ),
              if (_errorText != null) ...[
                const SizedBox(height: 8),
                Text(
                  _errorText!,
                  style: const TextStyle(
                    color: VitaTheme.alertRed,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: _type.color,
            foregroundColor: Colors.white,
          ),
          onPressed: _save,
          icon: const Icon(Icons.check_rounded, size: 18),
          label: const Text('Save Entry'),
        ),
      ],
    );
  }
}

class MedicalIdDialog {
  static Future<void> show(
    BuildContext context, {
    required AtlasController controller,
  }) {
    final p = controller.healthProfile;
    final sex = controller.activeSex;

    return showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: VitaTheme.alertRed.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.medical_information_rounded,
                color: VitaTheme.alertRed,
              ),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'Personal Medical ID',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
              ),
            ),
            IconButton(
              onPressed: () => Navigator.of(ctx).pop(),
              icon: const Icon(Icons.close_rounded),
            ),
          ],
        ),
        content: SizedBox(
          width: 400,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _IdRow('Name', p.name.trim().isEmpty ? 'Not set' : p.name.trim()),
                _IdRow(
                  'Age & Sex',
                  '${p.age != null ? '${p.age} yrs' : '--'} • ${sex.label}',
                ),
                _IdRow('Blood Group', p.bloodGroup.label, highlight: true),
                if (p.bloodGroup != BloodGroup.unknown) ...[
                  _IdRow('Can Receive RBCs', p.bloodGroup.canReceiveFrom),
                  _IdRow('Can Donate RBCs', p.bloodGroup.canDonateTo),
                ],
                _IdRow(
                  'Height / Weight',
                  '${p.heightCm != null ? '${p.heightCm!.round()} cm' : '--'} / '
                      '${p.weightKg != null ? '${p.weightKg!.toStringAsFixed(1)} kg' : '--'}'
                      '${p.bmi != null ? ' (BMI ${p.bmi!.toStringAsFixed(1)})' : ''}',
                ),
                _IdRow(
                  'Allergies',
                  p.allergies.trim().isEmpty ? 'None recorded' : p.allergies.trim(),
                  highlight: p.allergies.trim().isNotEmpty,
                ),
                _IdRow(
                  'Medications',
                  p.currentMedications.trim().isEmpty
                      ? 'None recorded'
                      : p.currentMedications.trim(),
                ),
                _IdRow(
                  'Emergency Contact',
                  p.emergencyContact.trim().isEmpty
                      ? 'Not set'
                      : p.emergencyContact.trim(),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () async {
                      final msg = await controller.exportDoctorPdfReport();
                      if (ctx.mounted) {
                        Navigator.of(ctx).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(msg)),
                        );
                      }
                    },
                    icon: const Icon(Icons.picture_as_pdf_rounded, size: 18),
                    label: const Text('Export Doctor-Visit PDF Report'),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final text = controller.buildDoctorSummary();
                      await Clipboard.setData(ClipboardData(text: text));
                      if (ctx.mounted) {
                        Navigator.of(ctx).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Doctor Visit Health Summary copied to clipboard!',
                            ),
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.copy_rounded, size: 18),
                    label: const Text('Copy Text Summary to Clipboard'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _IdRow extends StatelessWidget {
  const _IdRow(this.label, this.value, {this.highlight = false});

  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withValues(alpha: 0.62),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 13.2,
                fontWeight: highlight ? FontWeight.w800 : FontWeight.w600,
                color: highlight ? VitaTheme.alertRed : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class VitalsTrendSparkline extends StatelessWidget {
  const VitalsTrendSparkline({
    super.key,
    required this.entries,
    required this.color,
    required this.label,
    required this.unit,
  });

  final List<HealthLogEntry> entries;
  final Color color;
  final String label;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final numeric = entries
        .where((e) => e.valuePrimary != null)
        .take(12)
        .toList()
        .reversed
        .toList();
    if (numeric.length < 2) return const SizedBox.shrink();

    final values = numeric.map((e) => e.valuePrimary!).toList();
    final latest = values.last;
    final minVal = values.reduce(math.min);
    final maxVal = values.reduce(math.max);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.show_chart_rounded, color: color, size: 18),
                const SizedBox(width: 6),
                Text(
                  '$label Trend (${numeric.length} readings)',
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                Text(
                  'Latest: ${numeric.last.formattedReading}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 74,
              width: double.infinity,
              child: CustomPaint(
                painter: _SparklinePainter(
                  values: values,
                  secondaryValues: numeric
                      .map((e) => e.valueSecondary)
                      .whereType<double>()
                      .toList(),
                  color: color,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Min: ${minVal.toStringAsFixed(minVal % 1 == 0 ? 0 : 1)} $unit',
                  style: TextStyle(
                    fontSize: 11,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.60),
                  ),
                ),
                Text(
                  'Latest: ${latest.toStringAsFixed(latest % 1 == 0 ? 0 : 1)} $unit',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
                Text(
                  'Max: ${maxVal.toStringAsFixed(maxVal % 1 == 0 ? 0 : 1)} $unit',
                  style: TextStyle(
                    fontSize: 11,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.60),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  const _SparklinePainter({
    required this.values,
    required this.secondaryValues,
    required this.color,
  });

  final List<double> values;
  final List<double> secondaryValues;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;
    final all = [...values, ...secondaryValues];
    final minV = all.reduce(math.min);
    final maxV = all.reduce(math.max);
    final span = (maxV - minV).abs() < 0.01 ? 1.0 : (maxV - minV);
    const padY = 10.0;
    final usableH = size.height - padY * 2;

    Offset pt(int i, double v, int total) {
      final x = total == 1 ? size.width / 2 : (i / (total - 1)) * size.width;
      final y = size.height - padY - ((v - minV) / span) * usableH;
      return Offset(x, y);
    }

    void drawSeries(List<double> series, Color c, double width) {
      if (series.length < 2) return;
      final path = Path();
      for (int i = 0; i < series.length; i++) {
        final p = pt(i, series[i], series.length);
        if (i == 0) {
          path.moveTo(p.dx, p.dy);
        } else {
          path.lineTo(p.dx, p.dy);
        }
      }
      final paint = Paint()
        ..color = c
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(path, paint);

      final dotPaint = Paint()..color = c;
      for (int i = 0; i < series.length; i++) {
        canvas.drawCircle(pt(i, series[i], series.length), 3.2, dotPaint);
      }
    }

    // Soft area fill under primary curve
    final fillPath = Path();
    for (int i = 0; i < values.length; i++) {
      final p = pt(i, values[i], values.length);
      if (i == 0) {
        fillPath.moveTo(p.dx, size.height);
        fillPath.lineTo(p.dx, p.dy);
      } else {
        fillPath.lineTo(p.dx, p.dy);
      }
    }
    fillPath.lineTo(size.width, size.height);
    fillPath.close();
    canvas.drawPath(
      fillPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            color.withValues(alpha: 0.22),
            color.withValues(alpha: 0.01),
          ],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );

    drawSeries(values, color, 2.4);
    if (secondaryValues.length == values.length) {
      drawSeries(secondaryValues, color.withValues(alpha: 0.55), 1.8);
    }
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter oldDelegate) =>
      oldDelegate.values != values || oldDelegate.color != color;
}
