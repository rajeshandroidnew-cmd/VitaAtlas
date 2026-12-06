import 'dart:convert';
import 'package:archive/archive.dart';
import '../models/family_models.dart';
import '../models/health_profile.dart';
import '../models/organ_models.dart';

enum SyncMergeMode {
  merge,
  replace,
}

class VitaSyncPayload {
  const VitaSyncPayload({
    this.schemaVersion = 1,
    required this.exportedAt,
    required this.sourcePlatform,
    required this.themeDark,
    required this.activeMemberId,
    required this.familyMembers,
  });

  static const String codePrefix = 'VITA1:';

  final int schemaVersion;
  final DateTime exportedAt;
  final String sourcePlatform;
  final bool themeDark;
  final String activeMemberId;
  final List<FamilyMemberAccount> familyMembers;

  int get totalLogs =>
      familyMembers.fold<int>(0, (sum, m) => sum + m.healthLogs.length);

  int get totalReminders =>
      familyMembers.fold<int>(0, (sum, m) => sum + m.reminders.length);

  Map<String, dynamic> toJson() => {
        'app': 'VitaAtlas',
        'schemaVersion': schemaVersion,
        'exportedAt': exportedAt.toUtc().toIso8601String(),
        'sourcePlatform': sourcePlatform,
        'themeDark': themeDark,
        'activeMemberId': activeMemberId,
        'familyMembers': familyMembers.map((m) => m.toJson()).toList(),
      };

  String toJsonString({bool pretty = false}) => pretty
      ? const JsonEncoder.withIndent('  ').convert(toJson())
      : jsonEncode(toJson());

  String toCompactSyncCode() {
    final rawBytes = utf8.encode(toJsonString());
    final compressed = const GZipEncoder().encodeBytes(rawBytes);
    return '$codePrefix${base64UrlEncode(compressed)}';
  }

  factory VitaSyncPayload.fromJson(Map<String, dynamic> json) {
    final membersRaw = json['familyMembers'];
    if (membersRaw is! List || membersRaw.isEmpty) {
      throw const FormatException(
        'Sync data does not contain any VitaAtlas family profiles.',
      );
    }
    final members = membersRaw
        .whereType<Map<String, dynamic>>()
        .map(FamilyMemberAccount.fromJson)
        .toList();
    if (members.isEmpty) {
      throw const FormatException('Could not read family profiles from sync data.');
    }

    final activeId = (json['activeMemberId'] as String?) ?? members.first.id;
    return VitaSyncPayload(
      schemaVersion: (json['schemaVersion'] as num?)?.toInt() ?? 1,
      exportedAt: DateTime.tryParse((json['exportedAt'] as String?) ?? '') ??
          DateTime.now().toUtc(),
      sourcePlatform: (json['sourcePlatform'] as String?) ?? 'Unknown',
      themeDark: (json['themeDark'] as bool?) ?? false,
      activeMemberId:
          members.any((m) => m.id == activeId) ? activeId : members.first.id,
      familyMembers: members,
    );
  }

  static VitaSyncPayload parseAny(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) {
      throw const FormatException('Sync input is empty.');
    }

    String jsonStr;
    if (trimmed.startsWith(codePrefix)) {
      final b64 = trimmed.substring(codePrefix.length).replaceAll(RegExp(r'\s+'), '');
      try {
        final compressed = base64Url.decode(base64Url.normalize(b64));
        final decompressed = const GZipDecoder().decodeBytes(compressed);
        jsonStr = utf8.decode(decompressed);
      } catch (_) {
        throw const FormatException(
          'Invalid VitaAtlas Sync Code. Make sure the full VITA1:... code was copied.',
        );
      }
    } else if (trimmed.startsWith('{')) {
      jsonStr = trimmed;
    } else {
      throw const FormatException(
        'Unrecognized sync format. Expected a VITA1:... sync code or a .vitaatlas backup file.',
      );
    }

    try {
      final decoded = jsonDecode(jsonStr);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Sync file is not a valid JSON object.');
      }
      return VitaSyncPayload.fromJson(decoded);
    } on FormatException {
      rethrow;
    } catch (_) {
      throw const FormatException('Sync file could not be parsed.');
    }
  }
}

class SyncMergeResult {
  const SyncMergeResult({
    required this.mergedMembers,
    required this.activeMemberId,
    required this.themeDark,
    required this.addedProfiles,
    required this.mergedProfiles,
    required this.addedLogs,
    required this.totalLogs,
    required this.sourcePlatform,
  });

  final List<FamilyMemberAccount> mergedMembers;
  final String activeMemberId;
  final bool themeDark;
  final int addedProfiles;
  final int mergedProfiles;
  final int addedLogs;
  final int totalLogs;
  final String sourcePlatform;

  String get summaryText {
    final parts = <String>[
      '${mergedMembers.length} profile${mergedMembers.length == 1 ? '' : 's'}',
      if (addedProfiles > 0) '+$addedProfiles new',
      '$totalLogs log${totalLogs == 1 ? '' : 's'}',
      if (addedLogs > 0) '+$addedLogs added',
    ];
    return 'Synced with $sourcePlatform (${parts.join(', ')})';
  }
}

class SyncService {
  static String buildSyncFileName() {
    final now = DateTime.now();
    final date =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    return 'VitaAtlas_Sync_$date.vitaatlas';
  }

  static SyncMergeResult applySync({
    required VitaSyncPayload local,
    required VitaSyncPayload incoming,
    required SyncMergeMode mode,
  }) {
    if (mode == SyncMergeMode.replace) {
      final totalLogs = incoming.totalLogs;
      return SyncMergeResult(
        mergedMembers: _normalizeReminderIds(incoming.familyMembers),
        activeMemberId: incoming.activeMemberId,
        themeDark: incoming.themeDark,
        addedProfiles: incoming.familyMembers.length,
        mergedProfiles: 0,
        addedLogs: totalLogs,
        totalLogs: totalLogs,
        sourcePlatform: incoming.sourcePlatform,
      );
    }

    // Smart Two-Way Merge: combine profiles, logs, bookmarks, hydration & reminders without data loss
    final incomingIsNewer = !incoming.exportedAt.isBefore(local.exportedAt);
    final byId = <String, FamilyMemberAccount>{
      for (final m in local.familyMembers) m.id: m,
    };
    final order = <String>[for (final m in local.familyMembers) m.id];

    int addedProfiles = 0;
    int mergedProfiles = 0;
    int addedLogs = 0;

    for (final inc in incoming.familyMembers) {
      final existing = byId[inc.id];
      if (existing == null) {
        byId[inc.id] = inc;
        order.add(inc.id);
        addedProfiles++;
        addedLogs += inc.healthLogs.length;
      } else {
        final merged = _mergeMember(
          local: existing,
          incoming: inc,
          incomingIsNewer: incomingIsNewer,
        );
        addedLogs += (merged.healthLogs.length - existing.healthLogs.length)
            .clamp(0, 100000);
        byId[inc.id] = merged;
        mergedProfiles++;
      }
    }

    final mergedList = _normalizeReminderIds(
      order.map((id) => byId[id]!).toList(),
    );
    final activeId = mergedList.any((m) => m.id == local.activeMemberId)
        ? local.activeMemberId
        : mergedList.first.id;
    final totalLogs =
        mergedList.fold<int>(0, (sum, m) => sum + m.healthLogs.length);

    final localHasAnyProfileData = local.familyMembers.any(
      (m) => m.profile.hasBasicDetails || m.healthLogs.isNotEmpty,
    );
    final incomingHasAnyProfileData = incoming.familyMembers.any(
      (m) => m.profile.hasBasicDetails || m.healthLogs.isNotEmpty,
    );
    final preferIncomingGlobal = (incomingHasAnyProfileData && !localHasAnyProfileData)
        ? true
        : ((localHasAnyProfileData && !incomingHasAnyProfileData)
            ? false
            : incomingIsNewer);

    return SyncMergeResult(
      mergedMembers: mergedList,
      activeMemberId: activeId,
      themeDark: preferIncomingGlobal ? incoming.themeDark : local.themeDark,
      addedProfiles: addedProfiles,
      mergedProfiles: mergedProfiles,
      addedLogs: addedLogs,
      totalLogs: totalLogs,
      sourcePlatform: incoming.sourcePlatform,
    );
  }

  static FamilyMemberAccount _mergeMember({
    required FamilyMemberAccount local,
    required FamilyMemberAccount incoming,
    required bool incomingIsNewer,
  }) {
    final bool preferIncoming;
    if (incoming.profile.hasBasicDetails && !local.profile.hasBasicDetails) {
      preferIncoming = true;
    } else if (local.profile.hasBasicDetails &&
        !incoming.profile.hasBasicDetails) {
      preferIncoming = false;
    } else {
      preferIncoming = incomingIsNewer;
    }

    final mergedProfile = _mergeProfile(
      local: local.profile,
      incoming: incoming.profile,
      preferIncoming: preferIncoming,
    );

    // Union bookmarks preserving order
    final bookmarks = <String>[
      ...local.bookmarks,
      ...incoming.bookmarks.where((b) => !local.bookmarks.contains(b)),
    ];

    // Union health logs deduplicated by id, newest first
    final logMap = <String, HealthLogEntry>{
      for (final e in local.healthLogs) e.id: e,
    };
    for (final e in incoming.healthLogs) {
      logMap.putIfAbsent(e.id, () => e);
    }
    final mergedLogs = logMap.values.toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

    // Merge hydration for latest calendar date
    String waterDate = local.waterDateKey;
    int waterCount = local.waterGlasses;
    if (incoming.waterDateKey.compareTo(local.waterDateKey) > 0) {
      waterDate = incoming.waterDateKey;
      waterCount = incoming.waterGlasses;
    } else if (incoming.waterDateKey == local.waterDateKey) {
      waterCount = incoming.waterGlasses > local.waterGlasses
          ? incoming.waterGlasses
          : local.waterGlasses;
    }

    // Merge completed exercises for latest calendar date
    String doneDate = local.doneExercisesDateKey;
    List<String> doneKeys = local.doneExerciseKeys;
    if (incoming.doneExercisesDateKey.compareTo(local.doneExercisesDateKey) > 0) {
      doneDate = incoming.doneExercisesDateKey;
      doneKeys = incoming.doneExerciseKeys;
    } else if (incoming.doneExercisesDateKey == local.doneExercisesDateKey) {
      doneKeys = <String>{...local.doneExerciseKeys, ...incoming.doneExerciseKeys}
          .toList();
    }

    // Union reminders deduplicated by (category, hour, minute, lower-title)
    final remMap = <String, HealthReminder>{};
    String remKey(HealthReminder r) =>
        '${r.category.name}|${r.hour}:${r.minute}|${r.title.trim().toLowerCase()}';
    for (final r in local.reminders) {
      remMap[remKey(r)] = r;
    }
    for (final r in incoming.reminders) {
      final k = remKey(r);
      if (!remMap.containsKey(k)) {
        remMap[k] = r;
      } else if (preferIncoming) {
        remMap[k] = r;
      }
    }

    final BiologicalSex mergedSex = preferIncoming ? incoming.sex : local.sex;

    return local.copyWith(
      relation: preferIncoming ? incoming.relation : local.relation,
      avatarColorValue:
          preferIncoming ? incoming.avatarColorValue : local.avatarColorValue,
      sex: mergedSex,
      profile: mergedProfile,
      bookmarks: bookmarks,
      healthLogs: mergedLogs,
      waterDateKey: waterDate,
      waterGlasses: waterCount,
      doneExercisesDateKey: doneDate,
      doneExerciseKeys: doneKeys,
      reminders: remMap.values.toList(),
    );
  }

  static UserHealthProfile _mergeProfile({
    required UserHealthProfile local,
    required UserHealthProfile incoming,
    required bool preferIncoming,
  }) {
    String pickStr(String a, String b) {
      final ta = a.trim();
      final tb = b.trim();
      if (ta.isEmpty) return tb;
      if (tb.isEmpty) return ta;
      return preferIncoming ? tb : ta;
    }

    T? pickNum<T>(T? a, T? b) {
      if (a == null) return b;
      if (b == null) return a;
      return preferIncoming ? b : a;
    }

    final mergedBg = local.bloodGroup == BloodGroup.unknown
        ? incoming.bloodGroup
        : (incoming.bloodGroup == BloodGroup.unknown
            ? local.bloodGroup
            : (preferIncoming ? incoming.bloodGroup : local.bloodGroup));

    final mergedConditions = <String>{
      ...local.selectedConditionIds,
      ...incoming.selectedConditionIds,
    }.toList();

    String mergedCustom = local.customHealthHistory.trim();
    final incCustom = incoming.customHealthHistory.trim();
    if (mergedCustom.isEmpty) {
      mergedCustom = incCustom;
    } else if (incCustom.isNotEmpty &&
        !mergedCustom.toLowerCase().contains(incCustom.toLowerCase())) {
      mergedCustom = incCustom.toLowerCase().contains(mergedCustom.toLowerCase())
          ? incCustom
          : '$mergedCustom; $incCustom';
    }

    return UserHealthProfile(
      name: pickStr(local.name, incoming.name),
      age: pickNum(local.age, incoming.age),
      heightCm: pickNum(local.heightCm, incoming.heightCm),
      weightKg: pickNum(local.weightKg, incoming.weightKg),
      bloodGroup: mergedBg,
      activityLevel:
          preferIncoming ? incoming.activityLevel : local.activityLevel,
      smokingStatus:
          preferIncoming ? incoming.smokingStatus : local.smokingStatus,
      sleepHours: preferIncoming ? incoming.sleepHours : local.sleepHours,
      dietPreference:
          preferIncoming ? incoming.dietPreference : local.dietPreference,
      allergies: pickStr(local.allergies, incoming.allergies),
      currentMedications:
          pickStr(local.currentMedications, incoming.currentMedications),
      emergencyContact:
          pickStr(local.emergencyContact, incoming.emergencyContact),
      selectedConditionIds: mergedConditions,
      customHealthHistory: mergedCustom,
    );
  }

  static List<FamilyMemberAccount> _normalizeReminderIds(
    List<FamilyMemberAccount> members,
  ) {
    int nextId = 2001;
    return members.map((m) {
      final rems = m.reminders.map((r) => r.copyWith(id: nextId++)).toList();
      return m.copyWith(reminders: rems);
    }).toList();
  }
}
