import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vita_atlas/data/image_catalog.dart';
import 'package:vita_atlas/data/organs_repository.dart';
import 'package:vita_atlas/main.dart';
import 'package:vita_atlas/models/family_models.dart';
import 'package:vita_atlas/models/health_profile.dart';
import 'package:vita_atlas/models/organ_models.dart';
import 'package:vita_atlas/services/pdf_report_service.dart';
import 'package:vita_atlas/state/atlas_controller.dart';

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

  testWidgets('VitaAtlas v1.2 renders Family Switcher, Reminders, PDF Export & all 5 tabs',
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
  });
}
