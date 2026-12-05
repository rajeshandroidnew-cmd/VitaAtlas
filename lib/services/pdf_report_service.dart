import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../data/organs_repository.dart';
import '../data/personalization_engine.dart';
import '../models/family_models.dart';
import '../models/health_profile.dart';

class PdfReportService {
  /// Sanitizes text to clean WinAnsi / Latin-1 characters supported by
  /// built-in PDF Helvetica so exported reports never show missing-glyph boxes.
  static String _clean(String raw) {
    return raw
        .replaceAll('—', ' - ')
        .replaceAll('–', '-')
        .replaceAll('•', '|')
        .replaceAll('’', "'")
        .replaceAll('‘', "'")
        .replaceAll('“', '"')
        .replaceAll('”', '"')
        .replaceAll('≥', '>=')
        .replaceAll('≤', '<=')
        .replaceAll('°', ' deg ')
        .replaceAll('₂', '2')
        .replaceAll('₃', '3')
        .replaceAll('₁', '1')
        .replaceAll('²', '2')
        .replaceAll(RegExp(r'[^\x20-\x7E\n]'), '');
  }

  static Future<Uint8List> generateDoctorReport({
    required FamilyMemberAccount member,
    required PersonalizedPlan plan,
  }) async {
    final doc = pw.Document(
      title: _clean('VitaAtlas Health Report - ${member.displayName}'),
      author: 'VitaAtlas Human Organ & Health Atlas',
    );

    final profile = member.profile;
    final now = DateTime.now();
    final dateStr =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    final teal = PdfColor.fromHex('#0D7377');
    final tealSoft = PdfColor.fromHex('#E6F4F4');
    final slate = PdfColor.fromHex('#1E293B');
    final muted = PdfColor.fromHex('#64748B');
    final red = PdfColor.fromHex('#DC2626');
    final redSoft = PdfColor.fromHex('#FEF2F2');
    final borderGrey = PdfColor.fromHex('#CBD5E1');

    final conditionLabels = profile.selectedConditionIds
        .map((id) => PersonalizationEngine.conditionById(id)?.label)
        .whereType<String>()
        .map(_clean)
        .toList();

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(28),
        footer: (ctx) => pw.Container(
          margin: const pw.EdgeInsets.only(top: 12),
          padding: const pw.EdgeInsets.only(top: 8),
          decoration: pw.BoxDecoration(
            border: pw.Border(top: pw.BorderSide(color: borderGrey, width: 0.6)),
          ),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  'Educational Personal Health Summary generated locally in VitaAtlas v1.2 - share with a licensed physician.',
                  style: pw.TextStyle(fontSize: 8, color: muted),
                ),
              ),
              pw.Text(
                'Page ${ctx.pageNumber} of ${ctx.pagesCount}',
                style: pw.TextStyle(fontSize: 8, color: muted),
              ),
            ],
          ),
        ),
        build: (ctx) => [
          // Header Banner
          pw.Container(
            padding: const pw.EdgeInsets.all(16),
            decoration: pw.BoxDecoration(
              color: teal,
              borderRadius: pw.BorderRadius.circular(10),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'VitaAtlas - Doctor-Visit Health Report',
                      style: pw.TextStyle(
                        color: PdfColors.white,
                        fontSize: 17,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      _clean(
                        'Patient: ${member.displayName} (${member.relation.label})  |  ${member.sex.label} Anatomy Profile',
                      ),
                      style: const pw.TextStyle(
                        color: PdfColors.white,
                        fontSize: 10.5,
                      ),
                    ),
                  ],
                ),
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    pw.Text(
                      'Generated: $dateStr',
                      style: const pw.TextStyle(
                        color: PdfColors.white,
                        fontSize: 9.5,
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Container(
                      padding: const pw.EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: pw.BoxDecoration(
                        color: PdfColors.white,
                        borderRadius: pw.BorderRadius.circular(6),
                      ),
                      child: pw.Text(
                        'Blood Group: ${profile.bloodGroup.label}',
                        style: pw.TextStyle(
                          color: red,
                          fontSize: 10,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 14),

          // Snapshot Metrics Grid
          pw.Container(
            padding: const pw.EdgeInsets.all(12),
            decoration: pw.BoxDecoration(
              color: tealSoft,
              borderRadius: pw.BorderRadius.circular(8),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Row(
                  children: [
                    _metricCell('Age', profile.age != null ? '${profile.age} years' : 'Not set', slate, muted),
                    _metricCell(
                      'Height',
                      profile.heightCm != null ? '${profile.heightCm!.round()} cm' : 'Not set',
                      slate,
                      muted,
                    ),
                    _metricCell(
                      'Weight',
                      profile.weightKg != null ? '${profile.weightKg!.toStringAsFixed(1)} kg' : 'Not set',
                      slate,
                      muted,
                    ),
                    _metricCell(
                      'BMI',
                      profile.bmi != null
                          ? '${profile.bmi!.toStringAsFixed(1)} (${profile.bmiCategory})'
                          : 'Not set',
                      slate,
                      muted,
                    ),
                  ],
                ),
                pw.SizedBox(height: 8),
                pw.Row(
                  children: [
                    _metricCell('Activity', profile.activityLevel.label, slate, muted),
                    _metricCell('Avg Sleep', '${profile.sleepHours.toStringAsFixed(1)} hrs/night', slate, muted),
                    _metricCell('Smoking', profile.smokingStatus.label, slate, muted),
                    _metricCell(
                      'Daily Water Goal',
                      '${profile.dailyWaterLiters.toStringAsFixed(1)} L (${profile.dailyWaterGlasses} glasses)',
                      slate,
                      muted,
                    ),
                  ],
                ),
                if (profile.bloodGroup != BloodGroup.unknown) ...[
                  pw.SizedBox(height: 6),
                  pw.Text(
                    _clean(
                      'Red-Cell Compatibility (${profile.bloodGroup.label}): Receive from ${profile.bloodGroup.canReceiveFrom}  |  Donate to ${profile.bloodGroup.canDonateTo}',
                    ),
                    style: pw.TextStyle(fontSize: 8.5, color: slate),
                  ),
                ],
              ],
            ),
          ),
          pw.SizedBox(height: 12),

          // Emergency Medical ID Box
          pw.Container(
            padding: const pw.EdgeInsets.all(12),
            decoration: pw.BoxDecoration(
              color: redSoft,
              borderRadius: pw.BorderRadius.circular(8),
              border: pw.Border.all(color: red, width: 0.7),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'Emergency Medical ID, Allergies & Regular Medications',
                  style: pw.TextStyle(
                    fontSize: 11,
                    fontWeight: pw.FontWeight.bold,
                    color: red,
                  ),
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  _clean(
                    'Allergies: ${profile.allergies.trim().isEmpty ? 'None recorded' : profile.allergies.trim()}',
                  ),
                  style: pw.TextStyle(fontSize: 9.5, color: slate),
                ),
                pw.SizedBox(height: 3),
                pw.Text(
                  _clean(
                    'Current Medications: ${profile.currentMedications.trim().isEmpty ? 'None recorded' : profile.currentMedications.trim()}',
                  ),
                  style: pw.TextStyle(fontSize: 9.5, color: slate),
                ),
                pw.SizedBox(height: 3),
                pw.Text(
                  _clean(
                    'Emergency Contact: ${profile.emergencyContact.trim().isEmpty ? 'Not specified' : profile.emergencyContact.trim()}',
                  ),
                  style: pw.TextStyle(fontSize: 9.5, color: slate),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 14),

          // Conditions & History
          _sectionHeader('Health Conditions & Personal History', teal),
          pw.SizedBox(height: 5),
          pw.Text(
            'Selected Conditions: ${conditionLabels.isEmpty ? 'None selected' : conditionLabels.join(', ')}',
            style: pw.TextStyle(fontSize: 9.5, color: slate),
          ),
          if (profile.customHealthHistory.trim().isNotEmpty) ...[
            pw.SizedBox(height: 4),
            pw.Text(
              _clean('Additional Notes: ${profile.customHealthHistory.trim()}'),
              style: pw.TextStyle(fontSize: 9.5, color: slate),
            ),
          ],
          pw.SizedBox(height: 12),

          // Priority Organs
          _sectionHeader('Personalized Priority Organs (${plan.priorityOrgans.length})', teal),
          pw.SizedBox(height: 5),
          ...plan.priorityOrgans.take(6).map(
                (rec) => pw.Padding(
                  padding: const pw.EdgeInsets.only(bottom: 4),
                  child: pw.Text(
                    _clean(
                      '- ${rec.organ.name} (${rec.organ.system.label}): ${rec.reasons.join(' | ')}',
                    ),
                    style: pw.TextStyle(fontSize: 9.2, color: slate),
                  ),
                ),
              ),
          pw.SizedBox(height: 12),

          // Recommended Tailored Exercises
          _sectionHeader('Tailored Organ Exercises & Safety Guidance', teal),
          pw.SizedBox(height: 5),
          ...plan.tailoredExercises.take(6).map(
                (ex) => pw.Padding(
                  padding: const pw.EdgeInsets.only(bottom: 4),
                  child: pw.Text(
                    _clean(
                      '- ${ex.exercise.name} (${ex.organ.name}, ${ex.exercise.formattedDuration}, ${ex.exercise.frequency}) - ${ex.whyRecommended}'
                      '${ex.safetyTip != null ? ' [Safety: ${ex.safetyTip}]' : ''}',
                    ),
                    style: pw.TextStyle(fontSize: 9, color: slate),
                  ),
                ),
              ),
          pw.SizedBox(height: 12),

          // Preventive Screenings
          _sectionHeader('Preventive Checkup & Screening Reminders', teal),
          pw.SizedBox(height: 5),
          ...plan.screenings.map(
                (s) => pw.Padding(
                  padding: const pw.EdgeInsets.only(bottom: 3),
                  child: pw.Text(
                    _clean('- ${s.title} (${s.cadence}) - ${s.reason}'),
                    style: pw.TextStyle(fontSize: 9, color: slate),
                  ),
                ),
              ),
          pw.SizedBox(height: 14),

          // Recent Vitals & Symptom Log Table
          _sectionHeader('Recent Vitals, Symptoms & Exercise Log (${member.healthLogs.length} total)', teal),
          pw.SizedBox(height: 6),
          if (member.healthLogs.isEmpty)
            pw.Text(
              'No vitals or symptom entries recorded yet.',
              style: pw.TextStyle(fontSize: 9.2, color: muted),
            )
          else
            pw.TableHelper.fromTextArray(
              headerStyle: pw.TextStyle(
                fontSize: 8.8,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.white,
              ),
              headerDecoration: pw.BoxDecoration(color: teal),
              cellStyle: pw.TextStyle(fontSize: 8.5, color: slate),
              cellPadding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              border: pw.TableBorder.all(color: borderGrey, width: 0.5),
              headers: const ['Date', 'Category', 'Reading / Status', 'Organ & Notes'],
              data: member.healthLogs.take(20).map((log) {
                final d = log.timestamp;
                final dt =
                    '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')} '
                    '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
                final organName = log.relatedOrganId != null
                    ? OrgansRepository.byId(log.relatedOrganId!)?.name
                    : null;
                final reading = _clean(
                  [
                    if (log.formattedReading.isNotEmpty) log.formattedReading,
                    if (log.severity != null && log.severity != log.formattedReading)
                      log.severity!,
                  ].join(' | '),
                );
                final extra = _clean(
                  [
                    ?organName,
                    if (log.title != log.type.label) log.title,
                    if (log.notes.trim().isNotEmpty) log.notes.trim(),
                  ].join(' - '),
                );
                return [
                  dt,
                  _clean(log.type.label),
                  reading.isEmpty ? '-' : reading,
                  extra.isEmpty ? '-' : extra,
                ];
              }).toList(),
            ),
        ],
      ),
    );

    return doc.save();
  }

  static pw.Widget _metricCell(
    String label,
    String value,
    PdfColor textColor,
    PdfColor labelColor,
  ) {
    return pw.Expanded(
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(label, style: pw.TextStyle(fontSize: 8, color: labelColor)),
          pw.SizedBox(height: 2),
          pw.Text(
            _clean(value),
            style: pw.TextStyle(
              fontSize: 9.5,
              fontWeight: pw.FontWeight.bold,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _sectionHeader(String title, PdfColor accent) {
    return pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.only(bottom: 3),
      decoration: pw.BoxDecoration(
        border: pw.Border(bottom: pw.BorderSide(color: accent, width: 1.1)),
      ),
      child: pw.Text(
        _clean(title),
        style: pw.TextStyle(
          fontSize: 11.5,
          fontWeight: pw.FontWeight.bold,
          color: accent,
        ),
      ),
    );
  }

  static String buildFileName(FamilyMemberAccount member) {
    final safeName = member.displayName
        .replaceAll(RegExp(r'[^A-Za-z0-9_-]+'), '_')
        .replaceAll(RegExp(r'_+'), '_')
        .replaceAll(RegExp(r'^_|_$'), '');
    final now = DateTime.now();
    final date =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    return 'VitaAtlas_Report_${safeName.isEmpty ? 'Health' : safeName}_$date.pdf';
  }
}
