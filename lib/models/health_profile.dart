import 'package:material_ui/material_ui.dart';
import 'organ_models.dart';

enum BloodGroup {
  unknown('Not Set', 'Confirm via blood lab test', 'Confirm via blood lab test'),
  aPos('A+', 'A+, A-, O+, O-', 'A+, AB+'),
  aNeg('A-', 'A-, O-', 'A+, A-, AB+, AB-'),
  bPos('B+', 'B+, B-, O+, O-', 'B+, AB+'),
  bNeg('B-', 'B-, O-', 'B+, B-, AB+, AB-'),
  abPos('AB+', 'All Blood Types (Universal Recipient)', 'AB+ only'),
  abNeg('AB-', 'AB-, A-, B-, O-', 'AB+, AB-'),
  oPos('O+', 'O+, O-', 'O+, A+, B+, AB+'),
  oNeg('O-', 'O- only', 'All Blood Types (Universal Donor)');

  const BloodGroup(this.label, this.canReceiveFrom, this.canDonateTo);

  final String label;
  final String canReceiveFrom;
  final String canDonateTo;

  static BloodGroup fromName(String? value) {
    for (final bg in BloodGroup.values) {
      if (bg.name == value) return bg;
    }
    return BloodGroup.unknown;
  }
}

enum ActivityLevel {
  sedentary('Sedentary', 'Mostly desk / little exercise', 0.0),
  light('Lightly Active', '1–2 light walks/workouts/wk', 0.2),
  moderate('Moderately Active', '3–4 workouts/wk', 0.4),
  active('Very Active', '5+ intense workouts/wk', 0.65);

  const ActivityLevel(this.label, this.description, this.extraWaterLiters);

  final String label;
  final String description;
  final double extraWaterLiters;

  static ActivityLevel fromName(String? value) {
    for (final level in ActivityLevel.values) {
      if (level.name == value) return level;
    }
    return ActivityLevel.light;
  }
}

enum SmokingStatus {
  never('Non-Smoker'),
  former('Former Smoker'),
  current('Current Smoker');

  const SmokingStatus(this.label);
  final String label;

  static SmokingStatus fromName(String? value) {
    for (final s in SmokingStatus.values) {
      if (s.name == value) return s;
    }
    return SmokingStatus.never;
  }
}

enum DietPreference {
  balanced('Balanced Whole-Food'),
  vegetarian('Vegetarian'),
  vegan('Plant-Based / Vegan'),
  diabeticLowSugar('Low-Sugar / Diabetic'),
  heartLowSodium('Heart-Healthy / Low-Sodium');

  const DietPreference(this.label);
  final String label;

  static DietPreference fromName(String? value) {
    for (final d in DietPreference.values) {
      if (d.name == value) return d;
    }
    return DietPreference.balanced;
  }
}

enum HealthLogType {
  bloodPressure('Blood Pressure', Icons.favorite_rounded, Color(0xFFE11D48)),
  bloodSugar('Blood Sugar', Icons.bloodtype_rounded, Color(0xFF9333EA)),
  weight('Weight', Icons.monitor_weight_rounded, Color(0xFF0D7377)),
  heartRate('Heart Rate', Icons.monitor_heart_rounded, Color(0xFFEA580C)),
  symptom('Symptom / Note', Icons.edit_note_rounded, Color(0xFF4338CA)),
  exercise('Exercise Done', Icons.fitness_center_rounded, Color(0xFF15803D));

  const HealthLogType(this.label, this.icon, this.color);

  final String label;
  final IconData icon;
  final Color color;

  static HealthLogType fromName(String? value) {
    for (final t in HealthLogType.values) {
      if (t.name == value) return t;
    }
    return HealthLogType.symptom;
  }
}

class HealthConditionOption {
  const HealthConditionOption({
    required this.id,
    required this.label,
    required this.icon,
    required this.targetOrganIds,
    required this.priorityFruitKeys,
    required this.cautionNote,
    this.onlyForSex,
    this.exerciseTip,
  });

  final String id;
  final String label;
  final IconData icon;
  final List<String> targetOrganIds;
  final List<String> priorityFruitKeys;
  final String cautionNote;
  final BiologicalSex? onlyForSex;
  final String? exerciseTip;
}

class HealthLogEntry {
  const HealthLogEntry({
    required this.id,
    required this.timestamp,
    required this.type,
    required this.title,
    this.valuePrimary,
    this.valueSecondary,
    this.unit = '',
    this.severity,
    this.relatedOrganId,
    this.notes = '',
  });

  final String id;
  final DateTime timestamp;
  final HealthLogType type;
  final String title;
  final double? valuePrimary;
  final double? valueSecondary;
  final String unit;
  final String? severity; // e.g., Mild / Moderate / Severe or BP status
  final String? relatedOrganId;
  final String notes;

  String get formattedReading {
    if (type == HealthLogType.bloodPressure &&
        valuePrimary != null &&
        valueSecondary != null) {
      return '${valuePrimary!.round()}/${valueSecondary!.round()} mmHg';
    }
    if (valuePrimary != null) {
      final numStr = valuePrimary! % 1 == 0
          ? valuePrimary!.round().toString()
          : valuePrimary!.toStringAsFixed(1);
      return unit.isEmpty ? numStr : '$numStr $unit';
    }
    return severity ?? '';
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'timestamp': timestamp.toIso8601String(),
        'type': type.name,
        'title': title,
        'valuePrimary': valuePrimary,
        'valueSecondary': valueSecondary,
        'unit': unit,
        'severity': severity,
        'relatedOrganId': relatedOrganId,
        'notes': notes,
      };

  factory HealthLogEntry.fromJson(Map<String, dynamic> json) {
    return HealthLogEntry(
      id: (json['id'] as String?) ?? DateTime.now().millisecondsSinceEpoch.toString(),
      timestamp: DateTime.tryParse((json['timestamp'] as String?) ?? '') ??
          DateTime.now(),
      type: HealthLogType.fromName(json['type'] as String?),
      title: (json['title'] as String?) ?? 'Health Entry',
      valuePrimary: (json['valuePrimary'] as num?)?.toDouble(),
      valueSecondary: (json['valueSecondary'] as num?)?.toDouble(),
      unit: (json['unit'] as String?) ?? '',
      severity: json['severity'] as String?,
      relatedOrganId: json['relatedOrganId'] as String?,
      notes: (json['notes'] as String?) ?? '',
    );
  }
}

class UserHealthProfile {
  const UserHealthProfile({
    this.name = '',
    this.age,
    this.heightCm,
    this.weightKg,
    this.bloodGroup = BloodGroup.unknown,
    this.activityLevel = ActivityLevel.light,
    this.smokingStatus = SmokingStatus.never,
    this.sleepHours = 7.0,
    this.dietPreference = DietPreference.balanced,
    this.allergies = '',
    this.currentMedications = '',
    this.emergencyContact = '',
    this.selectedConditionIds = const <String>[],
    this.customHealthHistory = '',
  });

  final String name;
  final int? age;
  final double? heightCm;
  final double? weightKg;
  final BloodGroup bloodGroup;
  final ActivityLevel activityLevel;
  final SmokingStatus smokingStatus;
  final double sleepHours;
  final DietPreference dietPreference;
  final String allergies;
  final String currentMedications;
  final String emergencyContact;
  final List<String> selectedConditionIds;
  final String customHealthHistory;

  bool get hasBasicDetails =>
      name.trim().isNotEmpty ||
      age != null ||
      heightCm != null ||
      weightKg != null ||
      bloodGroup != BloodGroup.unknown ||
      selectedConditionIds.isNotEmpty ||
      customHealthHistory.trim().isNotEmpty;

  double? get bmi {
    if (heightCm == null || weightKg == null || heightCm! <= 50 || weightKg! <= 15) {
      return null;
    }
    final meters = heightCm! / 100.0;
    return weightKg! / (meters * meters);
  }

  String get bmiCategory {
    final val = bmi;
    if (val == null) return 'Enter height & weight';
    if (val < 18.5) return 'Underweight';
    if (val < 25.0) return 'Healthy Weight';
    if (val < 30.0) return 'Overweight';
    return 'Obese Range';
  }

  Color get bmiColor {
    final val = bmi;
    if (val == null) return const Color(0xFF64748B);
    if (val < 18.5) return const Color(0xFF0284C7);
    if (val < 25.0) return const Color(0xFF15803D);
    if (val < 30.0) return const Color(0xFFD97706);
    return const Color(0xFFDC2626);
  }

  double get dailyWaterLiters {
    final base = weightKg != null && weightKg! > 25
        ? (weightKg! * 0.032)
        : 2.1;
    final total = base + activityLevel.extraWaterLiters;
    return total.clamp(1.8, 3.8);
  }

  int get dailyWaterGlasses => (dailyWaterLiters / 0.25).round().clamp(7, 15);

  (int, int)? get zone2HeartRateRange {
    if (age == null || age! < 12 || age! > 105) return null;
    final maxHr = 220 - age!;
    return ((maxHr * 0.60).round(), (maxHr * 0.72).round());
  }

  UserHealthProfile copyWith({
    String? name,
    int? age,
    bool clearAge = false,
    double? heightCm,
    bool clearHeight = false,
    double? weightKg,
    bool clearWeight = false,
    BloodGroup? bloodGroup,
    ActivityLevel? activityLevel,
    SmokingStatus? smokingStatus,
    double? sleepHours,
    DietPreference? dietPreference,
    String? allergies,
    String? currentMedications,
    String? emergencyContact,
    List<String>? selectedConditionIds,
    String? customHealthHistory,
  }) {
    return UserHealthProfile(
      name: name ?? this.name,
      age: clearAge ? null : (age ?? this.age),
      heightCm: clearHeight ? null : (heightCm ?? this.heightCm),
      weightKg: clearWeight ? null : (weightKg ?? this.weightKg),
      bloodGroup: bloodGroup ?? this.bloodGroup,
      activityLevel: activityLevel ?? this.activityLevel,
      smokingStatus: smokingStatus ?? this.smokingStatus,
      sleepHours: sleepHours ?? this.sleepHours,
      dietPreference: dietPreference ?? this.dietPreference,
      allergies: allergies ?? this.allergies,
      currentMedications: currentMedications ?? this.currentMedications,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      selectedConditionIds: selectedConditionIds ?? this.selectedConditionIds,
      customHealthHistory: customHealthHistory ?? this.customHealthHistory,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'age': age,
        'heightCm': heightCm,
        'weightKg': weightKg,
        'bloodGroup': bloodGroup.name,
        'activityLevel': activityLevel.name,
        'smokingStatus': smokingStatus.name,
        'sleepHours': sleepHours,
        'dietPreference': dietPreference.name,
        'allergies': allergies,
        'currentMedications': currentMedications,
        'emergencyContact': emergencyContact,
        'selectedConditionIds': selectedConditionIds,
        'customHealthHistory': customHealthHistory,
      };

  factory UserHealthProfile.fromJson(Map<String, dynamic> json) {
    return UserHealthProfile(
      name: (json['name'] as String?) ?? '',
      age: (json['age'] as num?)?.toInt(),
      heightCm: (json['heightCm'] as num?)?.toDouble(),
      weightKg: (json['weightKg'] as num?)?.toDouble(),
      bloodGroup: BloodGroup.fromName(json['bloodGroup'] as String?),
      activityLevel: ActivityLevel.fromName(json['activityLevel'] as String?),
      smokingStatus: SmokingStatus.fromName(json['smokingStatus'] as String?),
      sleepHours: (json['sleepHours'] as num?)?.toDouble() ?? 7.0,
      dietPreference: DietPreference.fromName(json['dietPreference'] as String?),
      allergies: (json['allergies'] as String?) ?? '',
      currentMedications: (json['currentMedications'] as String?) ?? '',
      emergencyContact: (json['emergencyContact'] as String?) ?? '',
      selectedConditionIds: (json['selectedConditionIds'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const <String>[],
      customHealthHistory: (json['customHealthHistory'] as String?) ?? '',
    );
  }

  String toDoctorSummaryText({
    required BiologicalSex sex,
    required List<String> conditionLabels,
    required List<HealthLogEntry> recentLogs,
  }) {
    final buf = StringBuffer()
      ..writeln('=== VitaAtlas Personal Health Summary ===')
      ..writeln('Name: ${name.trim().isEmpty ? 'Not specified' : name.trim()}')
      ..writeln('Biological Sex: ${sex.label}')
      ..writeln('Age: ${age != null ? '$age years' : 'Not specified'}')
      ..writeln('Blood Group: ${bloodGroup.label}')
      ..writeln(
        'Height / Weight: ${heightCm != null ? '${heightCm!.toStringAsFixed(0)} cm' : '--'} / '
        '${weightKg != null ? '${weightKg!.toStringAsFixed(1)} kg' : '--'}'
        '${bmi != null ? ' (BMI ${bmi!.toStringAsFixed(1)} — $bmiCategory)' : ''}',
      )
      ..writeln('Activity: ${activityLevel.label} • Sleep: ${sleepHours.toStringAsFixed(1)} hrs/night')
      ..writeln('Smoking: ${smokingStatus.label} • Diet: ${dietPreference.label}');

    if (allergies.trim().isNotEmpty) {
      buf.writeln('Allergies: ${allergies.trim()}');
    }
    if (currentMedications.trim().isNotEmpty) {
      buf.writeln('Current Medications: ${currentMedications.trim()}');
    }
    if (conditionLabels.isNotEmpty) {
      buf.writeln('Health Conditions: ${conditionLabels.join(', ')}');
    }
    if (customHealthHistory.trim().isNotEmpty) {
      buf.writeln('Additional Health History: ${customHealthHistory.trim()}');
    }
    if (emergencyContact.trim().isNotEmpty) {
      buf.writeln('Emergency Contact: ${emergencyContact.trim()}');
    }

    if (recentLogs.isNotEmpty) {
      buf.writeln('\n--- Recent Vitals & Symptom Logs ---');
      for (final log in recentLogs.take(8)) {
        final d = log.timestamp;
        final dateStr =
            '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
        final val = log.formattedReading.isNotEmpty ? ' (${log.formattedReading})' : '';
        final note = log.notes.trim().isNotEmpty ? ' — ${log.notes.trim()}' : '';
        buf.writeln('• [$dateStr] ${log.type.label}: ${log.title}$val$note');
      }
    }
    buf.writeln('\nGenerated locally in VitaAtlas (educational summary).');
    return buf.toString();
  }
}
