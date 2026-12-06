import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/organs_repository.dart';
import '../data/personalization_engine.dart';
import '../models/family_models.dart';
import '../models/health_profile.dart';
import '../models/organ_models.dart';
import '../services/pdf_report_service.dart';
import '../services/platform_bridge.dart';
import '../services/sync_service.dart';

class FruitSummaryEntry {
  const FruitSummaryEntry({
    required this.imageKey,
    required this.displayName,
    required this.keyNutrients,
    required this.organs,
    required this.sampleBenefit,
  });

  final String imageKey;
  final String displayName;
  final String keyNutrients;
  final List<OrganInfo> organs;
  final String sampleBenefit;
}

class ExerciseWithOrgan {
  const ExerciseWithOrgan({
    required this.organ,
    required this.exercise,
  });

  final OrganInfo organ;
  final OrganExercise exercise;
}

class AtlasController extends ChangeNotifier {
  AtlasController() {
    _selectedOrganId = 'heart';
    _members = [
      FamilyMemberAccount(
        id: 'member_self',
        relation: FamilyRelation.self,
        avatarColorValue: FamilyMemberAccount.paletteColors.first,
        sex: BiologicalSex.male,
        profile: const UserHealthProfile(),
        bookmarks: const <String>['heart', 'brain', 'lungs', 'liver'],
        waterDateKey: _dateKey(DateTime.now()),
        doneExercisesDateKey: _dateKey(DateTime.now()),
        reminders: HealthReminder.starterPresets(2000),
      ),
    ];
    _activeMemberId = 'member_self';
  }

  // Legacy v1.0 / v1.1 keys (migrated automatically on first v1.2 launch)
  static const _kSexKey = 'vita_atlas_sex';
  static const _kThemeKey = 'vita_atlas_theme';
  static const _kBookmarksKey = 'vita_atlas_bookmarks';
  static const _kProfileKey = 'vita_atlas_health_profile_v1';
  static const _kLogsKey = 'vita_atlas_health_logs_v1';
  static const _kWaterDateKey = 'vita_atlas_water_date';
  static const _kWaterCountKey = 'vita_atlas_water_count';
  static const _kDoneExDateKey = 'vita_atlas_done_ex_date';
  static const _kDoneExKeysKey = 'vita_atlas_done_ex_keys';

  // v1.2 Multi-profile Family + Reminders storage keys
  static const _kFamilyMembersKey = 'vita_atlas_family_members_v2';
  static const _kActiveMemberKey = 'vita_atlas_active_member_v2';
  static const _kLastSyncedAtKey = 'vita_atlas_last_synced_at_v3';
  static const _kLastSyncSummaryKey = 'vita_atlas_last_sync_summary_v3';

  late List<FamilyMemberAccount> _members;
  late String _activeMemberId;
  ThemeMode _themeMode = ThemeMode.light;
  String _searchQuery = '';
  BodySystem? _selectedSystem;
  BodyRegion? _selectedRegion;
  late String _selectedOrganId;
  bool _loaded = false;
  DateTime? _lastSyncedAt;
  String _lastSyncSummary = '';

  static String _dateKey(DateTime dt) =>
      '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';

  List<FamilyMemberAccount> get familyMembers => List.unmodifiable(_members);

  FamilyMemberAccount get activeMember {
    for (final m in _members) {
      if (m.id == _activeMemberId) return m;
    }
    return _members.first;
  }

  BiologicalSex get activeSex => activeMember.sex;
  ThemeMode get themeMode => _themeMode;
  Set<String> get bookmarks => Set.unmodifiable(activeMember.bookmarks.toSet());
  String get searchQuery => _searchQuery;
  BodySystem? get selectedSystem => _selectedSystem;
  BodyRegion? get selectedRegion => _selectedRegion;
  bool get isLoaded => _loaded;
  DateTime? get lastSyncedAt => _lastSyncedAt;
  String get lastSyncSummary => _lastSyncSummary;

  UserHealthProfile get healthProfile => activeMember.profile;
  List<HealthLogEntry> get healthLogs =>
      List.unmodifiable(activeMember.healthLogs);
  List<HealthReminder> get reminders =>
      List.unmodifiable(activeMember.reminders);

  int get activeRemindersCount =>
      activeMember.reminders.where((r) => r.enabled).length;

  int get todayWaterGlasses {
    final nowKey = _dateKey(DateTime.now());
    return activeMember.waterDateKey == nowKey ? activeMember.waterGlasses : 0;
  }

  Set<String> get completedExercisesToday {
    final nowKey = _dateKey(DateTime.now());
    if (activeMember.doneExercisesDateKey != nowKey) return const <String>{};
    return Set.unmodifiable(activeMember.doneExerciseKeys.toSet());
  }

  List<OrganInfo> get activeOrgans => OrgansRepository.organsForSex(activeSex);

  PersonalizedPlan get personalizedPlan => PersonalizationEngine.buildPlan(
        profile: healthProfile,
        sex: activeSex,
        activeOrgans: activeOrgans,
      );

  List<String> personalReasonsForOrgan(OrganInfo organ) {
    if (!healthProfile.hasBasicDetails) return const <String>[];
    final plan = personalizedPlan;
    for (final rec in plan.priorityOrgans) {
      if (rec.organ.id == organ.id) return rec.reasons;
    }
    return const <String>[];
  }

  bool isExerciseDoneToday(String organId, String exerciseName) {
    return completedExercisesToday.contains('$organId::$exerciseName');
  }

  OrganInfo get selectedOrgan {
    final active = activeOrgans;
    for (final o in active) {
      if (o.id == _selectedOrganId) return o;
    }
    return active.first;
  }

  List<OrganInfo> get filteredOrgans {
    return activeOrgans.where((o) {
      if (_selectedSystem != null && o.system != _selectedSystem) return false;
      if (_searchQuery.trim().isNotEmpty && !o.matchesQuery(_searchQuery)) {
        return false;
      }
      return true;
    }).toList(growable: false);
  }

  List<OrganInfo> get regionOrgans {
    if (_selectedRegion == null) return activeOrgans;
    return activeOrgans
        .where((o) => o.region == _selectedRegion)
        .toList(growable: false);
  }

  List<OrganInfo> get bookmarkedOrgans {
    final bms = bookmarks;
    return activeOrgans
        .where((o) => bms.contains(o.id))
        .toList(growable: false);
  }

  bool isBookmarked(String organId) => activeMember.bookmarks.contains(organId);

  List<FruitSummaryEntry> get aggregatedFruits {
    final map = <String, List<(OrganInfo, OrganFruit)>>{};
    for (final organ in activeOrgans) {
      for (final f in organ.fruits) {
        map.putIfAbsent(f.imageKey, () => []).add((organ, f));
      }
    }
    final list = map.entries.map((entry) {
      final first = entry.value.first.$2;
      final organs = entry.value.map((e) => e.$1).toSet().toList();
      return FruitSummaryEntry(
        imageKey: entry.key,
        displayName: first.name,
        keyNutrients: first.keyNutrients,
        organs: organs,
        sampleBenefit: first.benefit,
      );
    }).toList()
      ..sort((a, b) => b.organs.length.compareTo(a.organs.length));
    return list;
  }

  List<ExerciseWithOrgan> get allExercises {
    final out = <ExerciseWithOrgan>[];
    for (final organ in activeOrgans) {
      for (final ex in organ.exercises) {
        out.add(ExerciseWithOrgan(organ: organ, exercise: ex));
      }
    }
    return out;
  }

  void _replaceActiveMember(FamilyMemberAccount updated) {
    final idx = _members.indexWhere((m) => m.id == updated.id);
    if (idx >= 0) {
      _members = List<FamilyMemberAccount>.from(_members)..[idx] = updated;
    }
  }

  void _remapSelectedOrganForSex(BiologicalSex sex) {
    final current = OrgansRepository.byId(_selectedOrganId);
    if (current != null && !current.isVisibleFor(sex)) {
      _selectedOrganId = switch (_selectedOrganId) {
        'prostate' => 'uterus',
        'testes' => 'ovaries',
        'epididymis_vas' => 'fallopian_tubes',
        'seminal_vesicles' => 'mammary_glands',
        'uterus' => 'prostate',
        'ovaries' => 'testes',
        'fallopian_tubes' => 'epididymis_vas',
        'mammary_glands' => 'seminal_vesicles',
        _ => 'heart',
      };
    }
  }

  Future<void> loadPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final themeStr = prefs.getString(_kThemeKey);
      _themeMode = themeStr == 'dark' ? ThemeMode.dark : ThemeMode.light;

      final familyRaw = prefs.getString(_kFamilyMembersKey);
      if (familyRaw != null && familyRaw.isNotEmpty) {
        final decoded = jsonDecode(familyRaw);
        if (decoded is List && decoded.isNotEmpty) {
          final parsed = decoded
              .whereType<Map<String, dynamic>>()
              .map(FamilyMemberAccount.fromJson)
              .toList();
          if (parsed.isNotEmpty) {
            _members = parsed;
            final savedActiveId = prefs.getString(_kActiveMemberKey);
            if (savedActiveId != null &&
                _members.any((m) => m.id == savedActiveId)) {
              _activeMemberId = savedActiveId;
            } else {
              _activeMemberId = _members.first.id;
            }
          }
        }
      } else {
        // Seamless v1.1 -> v1.2 single-profile migration
        final sexStr = prefs.getString(_kSexKey);
        final sex =
            sexStr == 'female' ? BiologicalSex.female : BiologicalSex.male;
        final savedBookmarks = prefs.getStringList(_kBookmarksKey) ??
            const <String>['heart', 'brain', 'lungs', 'liver'];

        UserHealthProfile migratedProfile = const UserHealthProfile();
        final profileRaw = prefs.getString(_kProfileKey);
        if (profileRaw != null && profileRaw.isNotEmpty) {
          final decoded = jsonDecode(profileRaw);
          if (decoded is Map<String, dynamic>) {
            migratedProfile = UserHealthProfile.fromJson(decoded);
          }
        }

        final migratedLogs = <HealthLogEntry>[];
        final logsRaw = prefs.getString(_kLogsKey);
        if (logsRaw != null && logsRaw.isNotEmpty) {
          final decoded = jsonDecode(logsRaw);
          if (decoded is List) {
            migratedLogs.addAll(
              decoded
                  .whereType<Map<String, dynamic>>()
                  .map(HealthLogEntry.fromJson),
            );
            migratedLogs.sort((a, b) => b.timestamp.compareTo(a.timestamp));
          }
        }

        final nowKey = _dateKey(DateTime.now());
        final waterCount = prefs.getString(_kWaterDateKey) == nowKey
            ? (prefs.getInt(_kWaterCountKey) ?? 0)
            : 0;
        final doneKeys = prefs.getString(_kDoneExDateKey) == nowKey
            ? (prefs.getStringList(_kDoneExKeysKey) ?? const <String>[])
            : const <String>[];

        _members = [
          FamilyMemberAccount(
            id: 'member_self',
            relation: FamilyRelation.self,
            avatarColorValue: FamilyMemberAccount.paletteColors.first,
            sex: sex,
            profile: migratedProfile,
            bookmarks: savedBookmarks,
            healthLogs: migratedLogs,
            waterDateKey: nowKey,
            waterGlasses: waterCount,
            doneExercisesDateKey: nowKey,
            doneExerciseKeys: doneKeys,
            reminders: HealthReminder.starterPresets(2000),
          ),
        ];
        _activeMemberId = 'member_self';
      }
      final lastSyncIso = prefs.getString(_kLastSyncedAtKey);
      if (lastSyncIso != null && lastSyncIso.isNotEmpty) {
        _lastSyncedAt = DateTime.tryParse(lastSyncIso);
      }
      _lastSyncSummary = prefs.getString(_kLastSyncSummaryKey) ?? '';
      _remapSelectedOrganForSex(activeSex);
      await _syncAllRemindersToNative();
    } catch (_) {
      // Fall back gracefully if storage unavailable in tests.
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> _persistFamilyState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = jsonEncode(_members.map((m) => m.toJson()).toList());
      await prefs.setString(_kFamilyMembersKey, encoded);
      await prefs.setString(_kActiveMemberKey, _activeMemberId);
    } catch (_) {}
  }

  Future<void> _syncAllRemindersToNative() async {
    final multiMember = _members.length > 1;
    final flat = <HealthReminder>[];
    for (final member in _members) {
      for (final rem in member.reminders) {
        if (!rem.enabled) continue;
        flat.add(
          multiMember
              ? rem.copyWith(title: '${member.displayName}: ${rem.title}')
              : rem,
        );
      }
    }
    await PlatformBridge.syncDailyReminders(flat);
  }

  // ==================== FAMILY PROFILES ====================

  Future<void> switchFamilyMember(String memberId) async {
    if (_activeMemberId == memberId) return;
    if (!_members.any((m) => m.id == memberId)) return;
    _activeMemberId = memberId;
    _remapSelectedOrganForSex(activeSex);
    notifyListeners();
    await _persistFamilyState();
  }

  Future<FamilyMemberAccount> addFamilyMember({
    required String name,
    required FamilyRelation relation,
    required BiologicalSex sex,
    int? age,
    BloodGroup bloodGroup = BloodGroup.unknown,
    int? avatarColorValue,
  }) async {
    final seed = 2000 + (_members.length * 100);
    final color = avatarColorValue ??
        FamilyMemberAccount
            .paletteColors[_members.length % FamilyMemberAccount.paletteColors.length];
    final created = FamilyMemberAccount(
      id: 'member_${DateTime.now().microsecondsSinceEpoch}',
      relation: relation,
      avatarColorValue: color,
      sex: sex,
      profile: UserHealthProfile(
        name: name.trim(),
        age: age,
        bloodGroup: bloodGroup,
      ),
      bookmarks: const <String>['heart', 'brain', 'lungs', 'liver'],
      waterDateKey: _dateKey(DateTime.now()),
      doneExercisesDateKey: _dateKey(DateTime.now()),
      reminders: HealthReminder.starterPresets(seed),
    );
    _members = [..._members, created];
    _activeMemberId = created.id;
    _remapSelectedOrganForSex(sex);
    notifyListeners();
    await _persistFamilyState();
    return created;
  }

  Future<void> updateFamilyMemberMeta({
    required String memberId,
    required FamilyRelation relation,
    required BiologicalSex sex,
    required int avatarColorValue,
    String? name,
  }) async {
    final idx = _members.indexWhere((m) => m.id == memberId);
    if (idx < 0) return;
    final current = _members[idx];
    final updated = current.copyWith(
      relation: relation,
      sex: sex,
      avatarColorValue: avatarColorValue,
      profile: name != null ? current.profile.copyWith(name: name.trim()) : null,
    );
    _members = List<FamilyMemberAccount>.from(_members)..[idx] = updated;
    if (memberId == _activeMemberId) {
      _remapSelectedOrganForSex(sex);
    }
    notifyListeners();
    await _persistFamilyState();
  }

  Future<bool> deleteFamilyMember(String memberId) async {
    if (_members.length <= 1) return false;
    _members = _members.where((m) => m.id != memberId).toList();
    if (_activeMemberId == memberId) {
      _activeMemberId = _members.first.id;
      _remapSelectedOrganForSex(activeSex);
    }
    notifyListeners();
    await _persistFamilyState();
    await _syncAllRemindersToNative();
    return true;
  }

  // ==================== HEALTH PROFILE & LOGS ====================

  Future<void> updateHealthProfile(UserHealthProfile updated) async {
    _replaceActiveMember(activeMember.copyWith(profile: updated));
    notifyListeners();
    await _persistFamilyState();
  }

  Future<void> addHealthLog(HealthLogEntry entry) async {
    final updatedLogs = [entry, ...activeMember.healthLogs];
    var updatedProfile = activeMember.profile;
    if (entry.type == HealthLogType.weight && entry.valuePrimary != null) {
      updatedProfile = updatedProfile.copyWith(weightKg: entry.valuePrimary);
    }
    _replaceActiveMember(
      activeMember.copyWith(
        healthLogs: updatedLogs,
        profile: updatedProfile,
      ),
    );
    notifyListeners();
    await _persistFamilyState();
  }

  Future<void> deleteHealthLog(String id) async {
    final updatedLogs =
        activeMember.healthLogs.where((e) => e.id != id).toList();
    _replaceActiveMember(activeMember.copyWith(healthLogs: updatedLogs));
    notifyListeners();
    await _persistFamilyState();
  }

  Future<void> incrementWater() async {
    final nowKey = _dateKey(DateTime.now());
    final current = todayWaterGlasses;
    if (current < 25) {
      _replaceActiveMember(
        activeMember.copyWith(
          waterDateKey: nowKey,
          waterGlasses: current + 1,
        ),
      );
      notifyListeners();
      await _persistFamilyState();
    }
  }

  Future<void> decrementWater() async {
    final nowKey = _dateKey(DateTime.now());
    final current = todayWaterGlasses;
    if (current > 0) {
      _replaceActiveMember(
        activeMember.copyWith(
          waterDateKey: nowKey,
          waterGlasses: current - 1,
        ),
      );
      notifyListeners();
      await _persistFamilyState();
    }
  }

  Future<void> markExerciseCompleted({
    required OrganInfo organ,
    required OrganExercise exercise,
  }) async {
    final nowKey = _dateKey(DateTime.now());
    final key = '${organ.id}::${exercise.name}';
    final doneSet = <String>{...completedExercisesToday, key};

    final entry = HealthLogEntry(
      id: 'ex_${DateTime.now().microsecondsSinceEpoch}',
      timestamp: DateTime.now(),
      type: HealthLogType.exercise,
      title: exercise.name,
      valuePrimary: (exercise.durationSeconds / 60.0),
      unit: 'min',
      severity: exercise.category,
      relatedOrganId: organ.id,
      notes: 'Completed for ${organ.name}',
    );
    _replaceActiveMember(
      activeMember.copyWith(
        doneExercisesDateKey: nowKey,
        doneExerciseKeys: doneSet.toList(),
        healthLogs: [entry, ...activeMember.healthLogs],
      ),
    );
    notifyListeners();
    await _persistFamilyState();
  }

  // ==================== DAILY REMINDERS ====================

  int _nextReminderId() {
    var maxId = 2000;
    for (final m in _members) {
      for (final r in m.reminders) {
        if (r.id > maxId) maxId = r.id;
      }
    }
    return maxId + 1;
  }

  Future<bool> toggleReminder(int reminderId, bool enabled) async {
    bool permissionGranted = true;
    if (enabled) {
      permissionGranted = await PlatformBridge.requestNotificationPermission();
    }
    final updated = activeMember.reminders
        .map((r) => r.id == reminderId ? r.copyWith(enabled: enabled) : r)
        .toList();
    _replaceActiveMember(activeMember.copyWith(reminders: updated));
    notifyListeners();
    await _persistFamilyState();
    await _syncAllRemindersToNative();
    return permissionGranted;
  }

  Future<bool> addReminder({
    required String title,
    required String body,
    required ReminderCategory category,
    required int hour,
    required int minute,
    bool enabled = true,
  }) async {
    bool permissionGranted = true;
    if (enabled) {
      permissionGranted = await PlatformBridge.requestNotificationPermission();
    }
    final reminder = HealthReminder(
      id: _nextReminderId(),
      title: title.trim().isEmpty ? category.defaultTitle : title.trim(),
      body: body.trim().isEmpty ? category.defaultBody : body.trim(),
      category: category,
      hour: hour,
      minute: minute,
      enabled: enabled,
    );
    _replaceActiveMember(
      activeMember.copyWith(reminders: [...activeMember.reminders, reminder]),
    );
    notifyListeners();
    await _persistFamilyState();
    await _syncAllRemindersToNative();
    return permissionGranted;
  }

  Future<void> updateReminderTime(int reminderId, int hour, int minute) async {
    final updated = activeMember.reminders
        .map(
          (r) => r.id == reminderId ? r.copyWith(hour: hour, minute: minute) : r,
        )
        .toList();
    _replaceActiveMember(activeMember.copyWith(reminders: updated));
    notifyListeners();
    await _persistFamilyState();
    await _syncAllRemindersToNative();
  }

  Future<void> deleteReminder(int reminderId) async {
    final updated =
        activeMember.reminders.where((r) => r.id != reminderId).toList();
    _replaceActiveMember(activeMember.copyWith(reminders: updated));
    notifyListeners();
    await _persistFamilyState();
    await _syncAllRemindersToNative();
  }

  Future<String> sendTestNotification() async {
    await PlatformBridge.requestNotificationPermission();
    return PlatformBridge.sendTestNotification(
      title: 'VitaAtlas — ${activeMember.displayName}',
      body:
          'Daily water, medicine & organ-exercise reminders are active! ($activeRemindersCount enabled)',
    );
  }

  // ==================== DOCTOR REPORTS (TEXT & PDF) ====================

  String buildDoctorSummary() {
    final labels = healthProfile.selectedConditionIds
        .map((id) => PersonalizationEngine.conditionById(id)?.label)
        .whereType<String>()
        .toList();
    return healthProfile.toDoctorSummaryText(
      sex: activeSex,
      conditionLabels: labels,
      recentLogs: healthLogs,
    );
  }

  Future<String> exportDoctorPdfReport({bool shareAfterSave = true}) async {
    final bytes = await PdfReportService.generateDoctorReport(
      member: activeMember,
      plan: personalizedPlan,
    );
    final fileName = PdfReportService.buildFileName(activeMember);
    return PlatformBridge.exportPdfBytes(
      bytes: bytes,
      fileName: fileName,
      shareAfterSave: shareAfterSave,
    );
  }

  // ==================== ANDROID <-> WINDOWS SYNC ====================

  VitaSyncPayload buildSyncPayload() {
    return VitaSyncPayload(
      exportedAt: DateTime.now().toUtc(),
      sourcePlatform: PlatformBridge.currentPlatformName,
      themeDark: _themeMode == ThemeMode.dark,
      activeMemberId: _activeMemberId,
      familyMembers: List<FamilyMemberAccount>.from(_members),
    );
  }

  String generateCompactSyncCode() => buildSyncPayload().toCompactSyncCode();

  Future<String> exportSyncBackupFile({bool shareAfterSave = true}) async {
    final payload = buildSyncPayload();
    final jsonText = payload.toJsonString(pretty: true);
    final fileName = SyncService.buildSyncFileName();
    return PlatformBridge.exportSyncFile(
      jsonContent: jsonText,
      fileName: fileName,
      shareAfterSave: shareAfterSave,
    );
  }

  Future<SyncMergeResult?> importSyncBackupFile({
    SyncMergeMode mode = SyncMergeMode.merge,
  }) async {
    final raw = await PlatformBridge.pickSyncFileContent();
    if (raw == null || raw.trim().isEmpty) return null;
    return importSyncData(raw, mode: mode);
  }

  Future<SyncMergeResult> importSyncData(
    String rawInput, {
    SyncMergeMode mode = SyncMergeMode.merge,
  }) async {
    final incoming = VitaSyncPayload.parseAny(rawInput);
    return applyIncomingSyncPayload(incoming, mode: mode);
  }

  Future<SyncMergeResult> applyIncomingSyncPayload(
    VitaSyncPayload incoming, {
    SyncMergeMode mode = SyncMergeMode.merge,
  }) async {
    final local = buildSyncPayload();
    final result = SyncService.applySync(
      local: local,
      incoming: incoming,
      mode: mode,
    );

    _members = result.mergedMembers;
    _activeMemberId = result.activeMemberId;
    _themeMode = result.themeDark ? ThemeMode.dark : ThemeMode.light;
    _lastSyncedAt = DateTime.now();
    _lastSyncSummary = result.summaryText;
    _remapSelectedOrganForSex(activeSex);
    notifyListeners();

    await _persistFamilyState();
    await _persistSyncMeta();
    await _syncAllRemindersToNative();
    return result;
  }

  Future<void> recordManualSyncNote(String note) async {
    _lastSyncedAt = DateTime.now();
    _lastSyncSummary = note;
    notifyListeners();
    await _persistSyncMeta();
  }

  Future<void> _persistSyncMeta() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (_lastSyncedAt != null) {
        await prefs.setString(
          _kLastSyncedAtKey,
          _lastSyncedAt!.toIso8601String(),
        );
      }
      await prefs.setString(_kLastSyncSummaryKey, _lastSyncSummary);
      await prefs.setString(
        _kThemeKey,
        _themeMode == ThemeMode.dark ? 'dark' : 'light',
      );
    } catch (_) {}
  }

  // ==================== GLOBAL ATLAS CONTROLS ====================

  Future<void> setSex(BiologicalSex sex) async {
    if (activeSex == sex) return;
    _replaceActiveMember(activeMember.copyWith(sex: sex));
    _remapSelectedOrganForSex(sex);
    notifyListeners();
    await _persistFamilyState();
  }

  Future<void> toggleTheme() async {
    _themeMode =
        _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _kThemeKey,
        _themeMode == ThemeMode.dark ? 'dark' : 'light',
      );
    } catch (_) {}
  }

  Future<void> toggleBookmark(String organId) async {
    final updated = List<String>.from(activeMember.bookmarks);
    if (updated.contains(organId)) {
      updated.remove(organId);
    } else {
      updated.add(organId);
    }
    _replaceActiveMember(activeMember.copyWith(bookmarks: updated));
    notifyListeners();
    await _persistFamilyState();
  }

  void selectOrgan(String organId) {
    if (_selectedOrganId == organId) return;
    _selectedOrganId = organId;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedSystem(BodySystem? system) {
    if (_selectedSystem == system) return;
    _selectedSystem = system;
    notifyListeners();
  }

  void setSelectedRegion(BodyRegion? region) {
    if (_selectedRegion == region) return;
    _selectedRegion = region;
    notifyListeners();
  }
}
