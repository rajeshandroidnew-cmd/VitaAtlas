import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vita_atlas/data/image_catalog.dart';
import 'package:vita_atlas/data/organs_repository.dart';
import 'package:vita_atlas/main.dart';
import 'package:vita_atlas/models/family_models.dart';
import 'package:vita_atlas/models/health_profile.dart';
import 'package:vita_atlas/models/organ_models.dart';
import 'package:vita_atlas/services/pdf_report_service.dart';
import 'package:vita_atlas/services/sync_service.dart';
import 'package:vita_atlas/services/wifi_sync_service.dart';
import 'package:vita_atlas/state/atlas_controller.dart';
import 'package:vita_atlas/widgets/sync_hub_tab.dart';

void main() {
  group('VitaAtlas Data Integrity (35 Male & 35 Female Organs)', () {
    test('provides exactly 35 organs for Male and 35 organs for Female', () {
      final maleOrgans = OrgansRepository.organsForSex(BiologicalSex.male);
      final femaleOrgans = OrgansRepository.organsForSex(BiologicalSex.female);

      expect(maleOrgans.length, 35);
      expect(femaleOrgans.length, 35);
      expect(OrgansRepository.sharedCount(), 31);
      expect(OrgansRepository.maleOnlyCount(), 4);
      expect(OrgansRepository.femaleOnlyCount(), 4);
      expect(OrgansRepository.allOrgans.length, 39);

      final ids = OrgansRepository.allOrgans.map((o) => o.id).toSet();
      expect(ids.length, 39);
    });

    test('every organ has verified HTTPS image, diseases, fruits, meds, exercises', () {
      for (final organ in OrgansRepository.allOrgans) {
        expect(ImageCatalog.organImages.containsKey(organ.id), isTrue);
        expect(ImageCatalog.organUrl(organ.id).startsWith('https://'), isTrue);
        expect(organ.diseases.length, greaterThanOrEqualTo(3));
        expect(organ.fruits.length, greaterThanOrEqualTo(3));
        expect(organ.medicines.length, greaterThanOrEqualTo(3));
        expect(organ.exercises.length, greaterThanOrEqualTo(2));
        expect(organ.maleNote.trim(), isNotEmpty);
        expect(organ.femaleNote.trim(), isNotEmpty);

        for (final fruit in organ.fruits) {
          expect(ImageCatalog.fruitImages.containsKey(fruit.imageKey), isTrue);
          expect(ImageCatalog.fruitUrl(fruit.imageKey).startsWith('https://'), isTrue);
        }
      }
    });

    test('Male/Female toggle switches sex-specific reproductive organs', () async {
      final controller = AtlasController();
      expect(controller.activeSex, BiologicalSex.male);
      expect(controller.activeOrgans.any((o) => o.id == 'prostate'), isTrue);
      expect(controller.activeOrgans.any((o) => o.id == 'uterus'), isFalse);

      await controller.setSex(BiologicalSex.female);
      expect(controller.activeSex, BiologicalSex.female);
      expect(controller.activeOrgans.any((o) => o.id == 'uterus'), isTrue);
      expect(controller.activeOrgans.any((o) => o.id == 'mammary_glands'), isTrue);
      expect(controller.activeOrgans.any((o) => o.id == 'prostate'), isFalse);
    });

    test('search finds organs by disease, fruit, medicine, and exercise', () {
      final controller = AtlasController();
      controller.setSearchQuery('diabetes');
      expect(controller.filteredOrgans.any((o) => o.id == 'pancreas'), isTrue);

      controller.setSearchQuery('lycopene');
      expect(controller.filteredOrgans.any((o) => o.id == 'prostate'), isTrue);

      controller.setSearchQuery('kegel');
      expect(
        controller.filteredOrgans.any((o) => o.id == 'urinary_bladder'),
        isTrue,
      );
    });
  });

  group('v1.2 Personalization, Family Mode, Daily Reminders & PDF Export', () {
    test('calculates BMI, hydration, heart rate zone, and custom keyword matching', () async {
      final controller = AtlasController();
      await controller.updateHealthProfile(
        const UserHealthProfile(
          name: 'Rajesh',
          age: 48,
          heightCm: 175,
          weightKg: 76,
          bloodGroup: BloodGroup.oPos,
          activityLevel: ActivityLevel.moderate,
          sleepHours: 6.0,
          selectedConditionIds: ['hypertension', 'diabetes'],
          customHealthHistory: 'mild seasonal sinus allergies and knee stiffness',
          currentMedications: 'Atorvastatin 20mg, Metformin',
        ),
      );

      final p = controller.healthProfile;
      expect(p.bmi, isNotNull);
      expect(p.bmi!, closeTo(24.8, 0.2));
      expect(p.bmiCategory, 'Healthy Weight');
      expect(p.bloodGroup, BloodGroup.oPos);
      expect(p.zone2HeartRateRange, (103, 124));

      final plan = controller.personalizedPlan;
      expect(plan.priorityOrgans.any((r) => r.organ.id == 'heart'), isTrue);
      expect(plan.priorityOrgans.any((r) => r.organ.id == 'pancreas'), isTrue);
      expect(
        plan.detectedCustomKeywords,
        containsAll(['Sinus history', 'Joint / Knee care']),
      );
      expect(
        plan.tailoredExercises
            .any((e) => e.exercise.name.contains('Isometric Wall Sit')),
        isTrue,
      );
      expect(
        plan.tailoredExercises.any((e) => e.exercise.name.contains('Soleus')),
        isTrue,
      );
      expect(plan.screenings.any((s) => s.title.contains('Colorectal')), isTrue);
      expect(plan.screenings.any((s) => s.title.contains('Prostate')), isTrue);
    });

    test('supports multiple isolated Family Profiles & automatic sex switching', () async {
      final controller = AtlasController();
      await controller.updateHealthProfile(
        const UserHealthProfile(name: 'Rajesh', bloodGroup: BloodGroup.oPos),
      );
      await controller.incrementWater();
      expect(controller.todayWaterGlasses, 1);

      final spouse = await controller.addFamilyMember(
        name: 'Priya',
        relation: FamilyRelation.spouse,
        sex: BiologicalSex.female,
        age: 42,
        bloodGroup: BloodGroup.aPos,
      );

      expect(controller.familyMembers.length, 2);
      expect(controller.activeMember.id, spouse.id);
      expect(controller.activeSex, BiologicalSex.female);
      expect(controller.activeOrgans.any((o) => o.id == 'uterus'), isTrue);
      expect(controller.todayWaterGlasses, 0);

      // Switch back to Rajesh
      await controller.switchFamilyMember('member_self');
      expect(controller.activeSex, BiologicalSex.male);
      expect(controller.activeOrgans.any((o) => o.id == 'prostate'), isTrue);
      expect(controller.todayWaterGlasses, 1);

      // Delete added member safely
      final deleted = await controller.deleteFamilyMember(spouse.id);
      expect(deleted, isTrue);
      expect(controller.familyMembers.length, 1);
      // Cannot delete last remaining profile
      expect(await controller.deleteFamilyMember('member_self'), isFalse);
    });

    test('manages daily water, medicine & exercise reminders', () async {
      final controller = AtlasController();
      final initialCount = controller.reminders.length;
      expect(initialCount, 3);
      expect(controller.activeRemindersCount, 0);

      await controller.addReminder(
        title: 'Take Metformin',
        body: 'Morning dose with breakfast',
        category: ReminderCategory.medicine,
        hour: 8,
        minute: 15,
        enabled: true,
      );

      expect(controller.reminders.length, initialCount + 1);
      expect(controller.activeRemindersCount, 1);

      final added = controller.reminders.last;
      expect(added.formattedTime, '8:15 AM');

      await controller.updateReminderTime(added.id, 20, 30);
      expect(controller.reminders.last.formattedTime, '8:30 PM');

      await controller.toggleReminder(added.id, false);
      expect(controller.activeRemindersCount, 0);

      await controller.deleteReminder(added.id);
      expect(controller.reminders.length, initialCount);
    });

    test('generates valid multi-section PDF Doctor-Visit Report bytes', () async {
      final controller = AtlasController();
      await controller.updateHealthProfile(
        const UserHealthProfile(
          name: 'Rajesh',
          age: 45,
          heightCm: 175,
          weightKg: 75,
          bloodGroup: BloodGroup.bPos,
          allergies: 'Penicillin',
          currentMedications: 'Atorvastatin 20mg',
          selectedConditionIds: ['hypertension'],
        ),
      );
      await controller.addHealthLog(
        HealthLogEntry(
          id: 'bp_pdf_1',
          timestamp: DateTime(2026, 12, 5, 8, 30),
          type: HealthLogType.bloodPressure,
          title: 'Blood Pressure',
          valuePrimary: 122,
          valueSecondary: 78,
          unit: 'mmHg',
          severity: 'Elevated',
        ),
      );

      final bytes = await PdfReportService.generateDoctorReport(
        member: controller.activeMember,
        plan: controller.personalizedPlan,
      );

      expect(bytes.length, greaterThan(1500));
      // Verify standard PDF header "%PDF-"
      expect(String.fromCharCodes(bytes.sublist(0, 5)), '%PDF-');

      final fileName = PdfReportService.buildFileName(controller.activeMember);
      expect(fileName, startsWith('VitaAtlas_Report_Rajesh_'));
      expect(fileName, endsWith('.pdf'));
    });
  });

  group('v1.3 Android <-> Windows Sync (Wi-Fi, .vitaatlas File & VITA1 Code)', () {
    test('encodes & decodes JSON .vitaatlas and VITA1 compact sync codes', () async {
      SharedPreferences.setMockInitialValues({});
      final controller = AtlasController();
      await controller.updateHealthProfile(
        const UserHealthProfile(
          name: 'Rajesh',
          age: 46,
          heightCm: 176,
          weightKg: 75,
          bloodGroup: BloodGroup.oPos,
          selectedConditionIds: ['hypertension', 'diabetes'],
          customHealthHistory: 'mild sinus allergy',
        ),
      );
      await controller.addHealthLog(
        HealthLogEntry(
          id: 'bp_sync_1',
          timestamp: DateTime(2026, 12, 5, 9, 0),
          type: HealthLogType.bloodPressure,
          title: 'Blood Pressure',
          valuePrimary: 118,
          valueSecondary: 76,
          unit: 'mmHg',
        ),
      );

      final payload = controller.buildSyncPayload();
      final jsonStr = payload.toJsonString(pretty: true);
      final compactCode = controller.generateCompactSyncCode();

      expect(compactCode, startsWith(VitaSyncPayload.codePrefix));
      expect(compactCode.length, lessThan(jsonStr.length));

      final fromJson = VitaSyncPayload.parseAny(jsonStr);
      final fromCode = VitaSyncPayload.parseAny(compactCode);

      expect(fromJson.familyMembers.length, 1);
      expect(fromJson.familyMembers.first.profile.name, 'Rajesh');
      expect(fromJson.familyMembers.first.profile.bloodGroup, BloodGroup.oPos);
      expect(fromJson.totalLogs, 1);

      expect(fromCode.familyMembers.length, 1);
      expect(fromCode.familyMembers.first.profile.name, 'Rajesh');
      expect(fromCode.familyMembers.first.profile.selectedConditionIds,
          containsAll(['hypertension', 'diabetes']));
      expect(fromCode.totalLogs, 1);

      expect(
        () => VitaSyncPayload.parseAny('not-valid-sync-data'),
        throwsFormatException,
      );
      expect(
        () => VitaSyncPayload.parseAny('VITA1:%%%corrupted%%%'),
        throwsFormatException,
      );
    });

    test('Smart Merge combines Android & Windows profiles, logs, conditions, hydration & reminders', () async {
      SharedPreferences.setMockInitialValues({});
      final androidCtrl = AtlasController();
      await androidCtrl.updateHealthProfile(
        const UserHealthProfile(
          name: 'Rajesh',
          age: 46,
          heightCm: 176,
          bloodGroup: BloodGroup.oPos,
          activityLevel: ActivityLevel.active,
          dietPreference: DietPreference.vegetarian,
          sleepHours: 7.5,
          selectedConditionIds: ['hypertension'],
          customHealthHistory: 'seasonal sinus allergies',
        ),
      );
      await androidCtrl.incrementWater();
      await androidCtrl.incrementWater();
      await androidCtrl.incrementWater();
      await androidCtrl.addHealthLog(
        HealthLogEntry(
          id: 'log_android_bp',
          timestamp: DateTime(2026, 12, 5, 8, 0),
          type: HealthLogType.bloodPressure,
          title: 'Blood Pressure',
          valuePrimary: 120,
          valueSecondary: 78,
          unit: 'mmHg',
        ),
      );
      await androidCtrl.addReminder(
        title: 'Take Morning Walk',
        body: '20 min brisk walk',
        category: ReminderCategory.exercise,
        hour: 7,
        minute: 0,
        enabled: true,
      );
      await androidCtrl.addFamilyMember(
        name: 'Priya',
        relation: FamilyRelation.spouse,
        sex: BiologicalSex.female,
        age: 42,
        bloodGroup: BloodGroup.aPos,
      );
      await androidCtrl.switchFamilyMember('member_self');

      final windowsCtrl = AtlasController();
      await windowsCtrl.updateHealthProfile(
        const UserHealthProfile(
          name: 'Rajesh',
          weightKg: 74,
          selectedConditionIds: ['diabetes'],
          customHealthHistory: 'knee stiffness',
        ),
      );
      await windowsCtrl.incrementWater();
      await windowsCtrl.addHealthLog(
        HealthLogEntry(
          id: 'log_windows_glucose',
          timestamp: DateTime(2026, 12, 5, 10, 0),
          type: HealthLogType.bloodSugar,
          title: 'Fasting Glucose',
          valuePrimary: 96,
          unit: 'mg/dL',
        ),
      );
      await windowsCtrl.addFamilyMember(
        name: 'Dad',
        relation: FamilyRelation.parent,
        sex: BiologicalSex.male,
        age: 72,
        bloodGroup: BloodGroup.bPos,
      );
      await windowsCtrl.switchFamilyMember('member_self');

      // Import Android compact sync code into Windows in Smart Merge mode
      final androidCode = androidCtrl.generateCompactSyncCode();
      final result = await windowsCtrl.importSyncData(
        androidCode,
        mode: SyncMergeMode.merge,
      );

      expect(result.addedProfiles, 1); // Priya added
      expect(windowsCtrl.familyMembers.length, 3); // Rajesh + Dad + Priya
      expect(windowsCtrl.healthProfile.heightCm, 176);
      expect(windowsCtrl.healthProfile.weightKg, 74);
      expect(windowsCtrl.healthProfile.bloodGroup, BloodGroup.oPos);
      expect(
        windowsCtrl.healthProfile.selectedConditionIds,
        containsAll(['hypertension', 'diabetes']),
      );
      expect(
        windowsCtrl.healthProfile.customHealthHistory.toLowerCase(),
        allOf(contains('sinus'), contains('knee')),
      );
      expect(windowsCtrl.healthLogs.length, 2);
      expect(windowsCtrl.todayWaterGlasses, 3); // max(3, 1)
      expect(
        windowsCtrl.reminders.any((r) => r.title == 'Take Morning Walk' && r.enabled),
        isTrue,
      );

      // Unique normalized reminder IDs across all family members
      final allRemIds = windowsCtrl.familyMembers
          .expand((m) => m.reminders.map((r) => r.id))
          .toList();
      expect(allRemIds.toSet().length, allRemIds.length);

      // Importing an older Android backup onto a fresh Windows install preserves settings & theme
      final olderAndroidPayload = VitaSyncPayload(
        exportedAt: DateTime.now().toUtc().subtract(const Duration(hours: 2)),
        sourcePlatform: 'Android',
        themeDark: true,
        activeMemberId: 'member_self',
        familyMembers: androidCtrl.familyMembers,
      );
      final freshWindows = AtlasController();
      await freshWindows.applyIncomingSyncPayload(
        olderAndroidPayload,
        mode: SyncMergeMode.merge,
      );
      expect(freshWindows.healthProfile.name, 'Rajesh');
      expect(freshWindows.healthProfile.activityLevel, ActivityLevel.active);
      expect(freshWindows.healthProfile.dietPreference, DietPreference.vegetarian);
      expect(freshWindows.healthProfile.sleepHours, 7.5);
      expect(freshWindows.themeMode, ThemeMode.dark);

      // Replace mode overwrites local profiles completely
      await windowsCtrl.applyIncomingSyncPayload(
        olderAndroidPayload,
        mode: SyncMergeMode.replace,
      );
      expect(windowsCtrl.familyMembers.length, 2); // Only Rajesh + Priya
      expect(
        windowsCtrl.familyMembers.any((m) => m.displayName == 'Dad'),
        isFalse,
      );
    });

    test('Direct Wi-Fi Sync Host <-> Client enforces 6-digit PIN and merges both devices', () async {
      SharedPreferences.setMockInitialValues({});
      final hostCtrl = AtlasController();
      await hostCtrl.updateHealthProfile(
        const UserHealthProfile(
          name: 'Rajesh',
          heightCm: 175,
          bloodGroup: BloodGroup.oPos,
          selectedConditionIds: ['hypertension'],
        ),
      );
      await hostCtrl.addHealthLog(
        HealthLogEntry(
          id: 'host_bp_1',
          timestamp: DateTime(2026, 12, 5, 7, 30),
          type: HealthLogType.bloodPressure,
          title: 'Blood Pressure',
          valuePrimary: 119,
          valueSecondary: 77,
          unit: 'mmHg',
        ),
      );

      final clientCtrl = AtlasController();
      await clientCtrl.updateHealthProfile(
        const UserHealthProfile(
          name: 'Rajesh',
          weightKg: 73,
          selectedConditionIds: ['sleep_insomnia'],
        ),
      );
      await clientCtrl.addFamilyMember(
        name: 'Aarav',
        relation: FamilyRelation.child,
        sex: BiologicalSex.male,
        age: 11,
        bloodGroup: BloodGroup.oPos,
      );
      await clientCtrl.switchFamilyMember('member_self');

      final host = await WifiSyncService.startHost(
        platformName: 'Windows',
        onSyncRequest: ({
          required String direction,
          VitaSyncPayload? incomingPayload,
        }) async {
          if (incomingPayload != null) {
            await hostCtrl.applyIncomingSyncPayload(
              incomingPayload,
              mode: SyncMergeMode.merge,
            );
          }
          return hostCtrl.buildSyncPayload();
        },
      );

      final prevHttpOverrides = HttpOverrides.current;
      HttpOverrides.global = null;
      try {
        final loopbackAddr = '127.0.0.1:${host.info.port}';
        final wrongPin = host.info.pin == '000000' ? '111111' : '000000';

        // 1. Wrong PIN must be rejected with HTTP 401 -> FormatException
        await expectLater(
          WifiSyncService.syncWithHost(
            rawAddress: loopbackAddr,
            pin: wrongPin,
            direction: WifiSyncDirection.twoWayMerge,
            localPayload: clientCtrl.buildSyncPayload(),
          ),
          throwsA(
            isA<FormatException>().having(
              (e) => e.message,
              'message',
              contains('Incorrect 6-digit Sync PIN'),
            ),
          ),
        );

        // 2. Valid pairing URI performs two-way merge updating BOTH host and client
        final pairingUri = 'vita-wifi://$loopbackAddr?pin=${host.info.pin}';
        final transfer = await WifiSyncService.syncWithHost(
          rawAddress: pairingUri,
          pin: '',
          direction: WifiSyncDirection.twoWayMerge,
          localPayload: clientCtrl.buildSyncPayload(),
        );
        expect(transfer.receivedPayload, isNotNull);
        await clientCtrl.applyIncomingSyncPayload(
          transfer.receivedPayload!,
          mode: SyncMergeMode.merge,
        );

        // Both Windows host and Android client now have identical merged family & vitals
        expect(hostCtrl.familyMembers.length, 2);
        expect(clientCtrl.familyMembers.length, 2);
        expect(hostCtrl.healthProfile.weightKg, 73);
        expect(clientCtrl.healthProfile.heightCm, 175);
        expect(clientCtrl.healthProfile.bloodGroup, BloodGroup.oPos);
        expect(
          hostCtrl.healthProfile.selectedConditionIds,
          containsAll(['hypertension', 'sleep_insomnia']),
        );
        expect(
          clientCtrl.healthProfile.selectedConditionIds,
          containsAll(['hypertension', 'sleep_insomnia']),
        );
        expect(clientCtrl.healthLogs.any((l) => l.id == 'host_bp_1'), isTrue);
      } finally {
        HttpOverrides.global = prevHttpOverrides;
        await host.stop();
      }
    });
  });

  testWidgets('VitaAtlas v1.3 renders Family Switcher, Reminders, PDF Export & Sync Hub',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final controller = AtlasController();
    await controller.updateHealthProfile(
      const UserHealthProfile(
        name: 'Rajesh',
        age: 42,
        heightCm: 174,
        weightKg: 74,
        bloodGroup: BloodGroup.oPos,
        selectedConditionIds: ['hypertension', 'sleep_insomnia'],
        customHealthHistory: 'seasonal sinus allergies',
      ),
    );

    await tester.pumpWidget(VitaAtlasApp(controller: controller));
    await tester.pump();

    expect(find.text('VitaAtlas'), findsOneWidget);

    // Open My Health tab
    await tester.tap(find.text('My Health'));
    await tester.pumpAndSettle();
    expect(find.text('Add Family'), findsOneWidget);
    expect(find.text('Hello, Rajesh'), findsOneWidget);
    expect(find.text('Blood: O+'), findsOneWidget);
    expect(find.text('Export PDF Report'), findsOneWidget);
    expect(find.text('Sync Phone/PC'), findsOneWidget);

    // Open Reminders sub-tab
    await tester.tap(find.text('Reminders'));
    await tester.pumpAndSettle();
    expect(find.text('Daily Reminders for Rajesh'), findsOneWidget);
    expect(find.text('Send Test Notification'), findsOneWidget);

    // Open Health Log sub-tab
    await tester.tap(find.text('Health Log'));
    await tester.pumpAndSettle();
    expect(
      find.text('Quick Record Vitals, Symptoms & Exercises'),
      findsOneWidget,
    );

    // Open My Profile sub-tab
    await tester.tap(find.text('My Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Basic Details & Body Metrics'), findsOneWidget);

    // Open Sync sub-tab
    await tester.tap(find.text('Sync'));
    await tester.pumpAndSettle();
    expect(find.text('Android <-> Windows Sync'), findsOneWidget);
    expect(find.text('1. Direct Wi-Fi Sync (Phone <-> Windows)'), findsOneWidget);
    expect(find.text('Start Wi-Fi Sync Host'), findsOneWidget);

    // Switch to Connect to Host view inside Direct Wi-Fi Sync
    await tester.tap(find.text('Connect to Host'));
    await tester.pumpAndSettle();
    expect(find.text('Sync Now Over Wi-Fi'), findsOneWidget);

    // Scroll SyncHubTab vertical list to verify Sync Backup File & Copy/Paste Sync Code sections
    final syncScrollable = find
        .descendant(
          of: find.byType(SyncHubTab),
          matching: find.byType(Scrollable),
        )
        .first;

    await tester.scrollUntilVisible(
      find.text('Export Sync File'),
      300,
      scrollable: syncScrollable,
    );
    expect(find.text('2. Sync Backup File (.vitaatlas)'), findsOneWidget);
    expect(find.text('Export Sync File'), findsOneWidget);
    expect(find.text('Import Sync File'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Apply Sync Code'),
      300,
      scrollable: syncScrollable,
    );
    expect(find.text('3. Quick Copy / Paste Sync Code'), findsOneWidget);
    expect(find.text('Copy My VitaAtlas Sync Code'), findsOneWidget);
    expect(find.text('Apply Sync Code'), findsOneWidget);
  });
}
