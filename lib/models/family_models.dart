import 'package:material_ui/material_ui.dart';
import 'health_profile.dart';
import 'organ_models.dart';

enum FamilyRelation {
  self('Self', Icons.person_rounded),
  spouse('Spouse / Partner', Icons.favorite_rounded),
  parent('Parent', Icons.elderly_rounded),
  child('Child', Icons.child_care_rounded),
  sibling('Sibling', Icons.group_rounded),
  other('Family Member', Icons.people_rounded);

  const FamilyRelation(this.label, this.icon);

  final String label;
  final IconData icon;

  static FamilyRelation fromName(String? value) {
    for (final r in FamilyRelation.values) {
      if (r.name == value) return r;
    }
    return FamilyRelation.other;
  }
}

enum ReminderCategory {
  water(
    'Water Hydration',
    Icons.water_drop_rounded,
    Color(0xFF0284C7),
    'Time to Hydrate',
    'Drink a fresh glass of water to support your kidneys, brain & circulation.',
  ),
  medicine(
    'Medicine',
    Icons.medication_rounded,
    Color(0xFF4338CA),
    'Daily Medicine Check',
    'Take your prescribed medication on schedule as directed by your doctor.',
  ),
  exercise(
    'Organ Exercise',
    Icons.fitness_center_rounded,
    Color(0xFFD97706),
    'Daily Movement Break',
    'Complete your tailored organ exercise or a brisk 15-minute walk.',
  );

  const ReminderCategory(
    this.label,
    this.icon,
    this.color,
    this.defaultTitle,
    this.defaultBody,
  );

  final String label;
  final IconData icon;
  final Color color;
  final String defaultTitle;
  final String defaultBody;

  static ReminderCategory fromName(String? value) {
    for (final c in ReminderCategory.values) {
      if (c.name == value) return c;
    }
    return ReminderCategory.water;
  }
}

class HealthReminder {
  const HealthReminder({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.hour,
    required this.minute,
    this.enabled = true,
  });

  final int id;
  final String title;
  final String body;
  final ReminderCategory category;
  final int hour; // 0..23
  final int minute; // 0..59
  final bool enabled;

  String get formattedTime {
    final h12 = hour % 12 == 0 ? 12 : hour % 12;
    final m = minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    return '$h12:$m $period';
  }

  HealthReminder copyWith({
    int? id,
    String? title,
    String? body,
    ReminderCategory? category,
    int? hour,
    int? minute,
    bool? enabled,
  }) {
    return HealthReminder(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      category: category ?? this.category,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      enabled: enabled ?? this.enabled,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'body': body,
        'category': category.name,
        'hour': hour,
        'minute': minute,
        'enabled': enabled,
      };

  factory HealthReminder.fromJson(Map<String, dynamic> json) {
    return HealthReminder(
      id: (json['id'] as num?)?.toInt() ?? 2001,
      title: (json['title'] as String?) ?? 'VitaAtlas Health Reminder',
      body: (json['body'] as String?) ?? 'Time for your daily wellness habit.',
      category: ReminderCategory.fromName(json['category'] as String?),
      hour: ((json['hour'] as num?)?.toInt() ?? 9).clamp(0, 23),
      minute: ((json['minute'] as num?)?.toInt() ?? 0).clamp(0, 59),
      enabled: (json['enabled'] as bool?) ?? true,
    );
  }

  static List<HealthReminder> starterPresets(int seedBase) => [
        HealthReminder(
          id: seedBase + 1,
          title: 'Morning Hydration',
          body: 'Start your day with a full glass of water for brain & kidney health.',
          category: ReminderCategory.water,
          hour: 9,
          minute: 0,
          enabled: false,
        ),
        HealthReminder(
          id: seedBase + 2,
          title: 'Daily Medicine Check',
          body: 'Review and take your scheduled daily medications as prescribed.',
          category: ReminderCategory.medicine,
          hour: 8,
          minute: 30,
          enabled: false,
        ),
        HealthReminder(
          id: seedBase + 3,
          title: 'Evening Walk & Mobility',
          body: 'Take a 15-minute post-meal walk or start your VitaAtlas guided timer.',
          category: ReminderCategory.exercise,
          hour: 18,
          minute: 30,
          enabled: false,
        ),
      ];
}

class FamilyMemberAccount {
  const FamilyMemberAccount({
    required this.id,
    required this.relation,
    required this.avatarColorValue,
    required this.sex,
    required this.profile,
    this.bookmarks = const <String>['heart', 'brain', 'lungs', 'liver'],
    this.healthLogs = const <HealthLogEntry>[],
    this.waterDateKey = '',
    this.waterGlasses = 0,
    this.doneExercisesDateKey = '',
    this.doneExerciseKeys = const <String>[],
    this.reminders = const <HealthReminder>[],
  });

  final String id;
  final FamilyRelation relation;
  final int avatarColorValue;
  final BiologicalSex sex;
  final UserHealthProfile profile;
  final List<String> bookmarks;
  final List<HealthLogEntry> healthLogs;
  final String waterDateKey;
  final int waterGlasses;
  final String doneExercisesDateKey;
  final List<String> doneExerciseKeys;
  final List<HealthReminder> reminders;

  Color get avatarColor => Color(avatarColorValue);

  String get displayName =>
      profile.name.trim().isNotEmpty ? profile.name.trim() : relation.label;

  String get initials {
    final parts = displayName.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'VA';
    if (parts.length == 1) {
      return parts.first.substring(0, parts.first.length >= 2 ? 2 : 1).toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  FamilyMemberAccount copyWith({
    String? id,
    FamilyRelation? relation,
    int? avatarColorValue,
    BiologicalSex? sex,
    UserHealthProfile? profile,
    List<String>? bookmarks,
    List<HealthLogEntry>? healthLogs,
    String? waterDateKey,
    int? waterGlasses,
    String? doneExercisesDateKey,
    List<String>? doneExerciseKeys,
    List<HealthReminder>? reminders,
  }) {
    return FamilyMemberAccount(
      id: id ?? this.id,
      relation: relation ?? this.relation,
      avatarColorValue: avatarColorValue ?? this.avatarColorValue,
      sex: sex ?? this.sex,
      profile: profile ?? this.profile,
      bookmarks: bookmarks ?? this.bookmarks,
      healthLogs: healthLogs ?? this.healthLogs,
      waterDateKey: waterDateKey ?? this.waterDateKey,
      waterGlasses: waterGlasses ?? this.waterGlasses,
      doneExercisesDateKey: doneExercisesDateKey ?? this.doneExercisesDateKey,
      doneExerciseKeys: doneExerciseKeys ?? this.doneExerciseKeys,
      reminders: reminders ?? this.reminders,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'relation': relation.name,
        'avatarColorValue': avatarColorValue,
        'sex': sex.name,
        'profile': profile.toJson(),
        'bookmarks': bookmarks,
        'healthLogs': healthLogs.map((e) => e.toJson()).toList(),
        'waterDateKey': waterDateKey,
        'waterGlasses': waterGlasses,
        'doneExercisesDateKey': doneExercisesDateKey,
        'doneExerciseKeys': doneExerciseKeys,
        'reminders': reminders.map((r) => r.toJson()).toList(),
      };

  factory FamilyMemberAccount.fromJson(Map<String, dynamic> json) {
    final sex = (json['sex'] as String?) == 'female'
        ? BiologicalSex.female
        : BiologicalSex.male;
    final profileMap = json['profile'];
    final profile = profileMap is Map<String, dynamic>
        ? UserHealthProfile.fromJson(profileMap)
        : const UserHealthProfile();
    final logs = (json['healthLogs'] as List<dynamic>?)
            ?.whereType<Map<String, dynamic>>()
            .map(HealthLogEntry.fromJson)
            .toList() ??
        const <HealthLogEntry>[];
    final rems = (json['reminders'] as List<dynamic>?)
            ?.whereType<Map<String, dynamic>>()
            .map(HealthReminder.fromJson)
            .toList() ??
        const <HealthReminder>[];
    final bms = (json['bookmarks'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList() ??
        const <String>['heart', 'brain', 'lungs', 'liver'];
    final doneKeys = (json['doneExerciseKeys'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList() ??
        const <String>[];

    return FamilyMemberAccount(
      id: (json['id'] as String?) ?? 'member_self',
      relation: FamilyRelation.fromName(json['relation'] as String?),
      avatarColorValue: (json['avatarColorValue'] as num?)?.toInt() ?? 0xFF0D7377,
      sex: sex,
      profile: profile,
      bookmarks: bms,
      healthLogs: logs,
      waterDateKey: (json['waterDateKey'] as String?) ?? '',
      waterGlasses: (json['waterGlasses'] as num?)?.toInt() ?? 0,
      doneExercisesDateKey: (json['doneExercisesDateKey'] as String?) ?? '',
      doneExerciseKeys: doneKeys,
      reminders: rems,
    );
  }

  static const List<int> paletteColors = [
    0xFF0D7377,
    0xFF0284C7,
    0xFFDB2777,
    0xFF7C3AED,
    0xFFD97706,
    0xFF15803D,
  ];
}
