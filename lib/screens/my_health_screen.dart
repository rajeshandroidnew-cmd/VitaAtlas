import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../data/image_catalog.dart';
import '../data/organs_repository.dart';
import '../data/personalization_engine.dart';
import '../models/family_models.dart';
import '../models/health_profile.dart';
import '../models/organ_models.dart';
import '../state/atlas_controller.dart';
import '../theme/vita_theme.dart';
import '../widgets/exercise_timer_dialog.dart';
import '../widgets/family_and_reminder_dialogs.dart';
import '../widgets/health_log_dialogs.dart';
import '../widgets/network_medical_image.dart';
import '../widgets/sync_hub_tab.dart';
import 'organ_detail_screen.dart';

class MyHealthScreen extends StatefulWidget {
  const MyHealthScreen({
    super.key,
    required this.controller,
  });

  final AtlasController controller;

  @override
  State<MyHealthScreen> createState() => _MyHealthScreenState();
}

class _MyHealthScreenState extends State<MyHealthScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _goToTab(int index) {
    _tabController.animateTo(index);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scheme = Theme.of(context).colorScheme;
    final members = widget.controller.familyMembers;
    final active = widget.controller.activeMember;

    return Column(
      children: [
        // Multi-Profile Family Member Switcher Bar
        SizedBox(
          height: 46,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            children: [
              ...members.map((member) {
                final isSel = member.id == active.id;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: InputChip(
                    selected: isSel,
                    selectedColor: member.avatarColor.withValues(alpha: 0.20),
                    side: BorderSide(
                      color: isSel
                          ? member.avatarColor
                          : member.avatarColor.withValues(alpha: 0.25),
                      width: isSel ? 1.5 : 1.0,
                    ),
                    avatar: CircleAvatar(
                      backgroundColor: member.avatarColor,
                      radius: 12,
                      child: Text(
                        member.initials,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    label: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          member.displayName,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight:
                                isSel ? FontWeight.w800 : FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 3),
                        Icon(
                          member.sex.icon,
                          size: 13,
                          color: VitaTheme.sexColor(member.sex, dark: isDark),
                        ),
                      ],
                    ),
                    onSelected: (_) =>
                        widget.controller.switchFamilyMember(member.id),
                    onDeleted: isSel
                        ? () => FamilyMemberDialog.show(
                              context,
                              controller: widget.controller,
                              editingMember: member,
                            )
                        : null,
                    deleteIcon: const Icon(Icons.edit_outlined, size: 15),
                    deleteButtonTooltipMessage: 'Edit family member',
                  ),
                );
              }),
              ActionChip(
                avatar: const Icon(Icons.person_add_alt_1_rounded, size: 16),
                label: const Text(
                  'Add Family',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                ),
                onPressed: () => FamilyMemberDialog.show(
                  context,
                  controller: widget.controller,
                ),
              ),
            ],
          ),
        ),

        // 5 Sub-Tabs: For You | My Profile | Reminders | Health Log | Sync
        Container(
          margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          decoration: BoxDecoration(
            color: isDark
                ? const Color(0xFF101C24)
                : Colors.teal.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(14),
          ),
          child: TabBar(
            controller: _tabController,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            dividerColor: Colors.transparent,
            indicatorSize: TabBarIndicatorSize.tab,
            indicator: BoxDecoration(
              color: isDark ? VitaTheme.primaryTealDark : VitaTheme.primaryTeal,
              borderRadius: BorderRadius.circular(12),
            ),
            labelColor: Colors.white,
            unselectedLabelColor: scheme.onSurface.withValues(alpha: 0.72),
            labelStyle:
                const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
            padding: const EdgeInsets.all(4),
            tabs: [
              const Tab(text: 'For You'),
              const Tab(text: 'My Profile'),
              Tab(
                text: widget.controller.activeRemindersCount > 0
                    ? 'Reminders (${widget.controller.activeRemindersCount})'
                    : 'Reminders',
              ),
              const Tab(text: 'Health Log'),
              const Tab(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.sync_rounded, size: 15),
                    SizedBox(width: 4),
                    Text('Sync'),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _ForYouTab(
                controller: widget.controller,
                onEditProfile: () => _goToTab(1),
                onOpenReminders: () => _goToTab(2),
                onOpenLog: () => _goToTab(3),
                onOpenSync: () => _goToTab(4),
              ),
              _ProfileEditorTab(
                key: ValueKey(active.id),
                controller: widget.controller,
                onSaved: () => _goToTab(0),
              ),
              _RemindersTab(controller: widget.controller),
              _HealthLogTab(controller: widget.controller),
              SyncHubTab(controller: widget.controller),
            ],
          ),
        ),
      ],
    );
  }
}

// =============================================================================
// TAB 1: FOR YOU (PERSONALIZED HEALTH PLAN)
// =============================================================================
class _ForYouTab extends StatelessWidget {
  const _ForYouTab({
    required this.controller,
    required this.onEditProfile,
    required this.onOpenReminders,
    required this.onOpenLog,
    required this.onOpenSync,
  });

  final AtlasController controller;
  final VoidCallback onEditProfile;
  final VoidCallback onOpenReminders;
  final VoidCallback onOpenLog;
  final VoidCallback onOpenSync;

  void _openOrgan(BuildContext context, OrganInfo organ) {
    controller.selectOrgan(organ.id);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => OrganDetailScreen(
          controller: controller,
          organ: organ,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = controller.healthProfile;
    final plan = controller.personalizedPlan;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scheme = Theme.of(context).colorScheme;
    final waterNow = controller.todayWaterGlasses;
    final waterGoal = profile.dailyWaterGlasses;
    final waterPct = (waterNow / waterGoal).clamp(0.0, 1.0);
    final doneCount = controller.completedExercisesToday.length;

    final greeting = profile.name.trim().isNotEmpty
        ? 'Hello, ${profile.name.trim()}'
        : 'Your Personal Health Plan';

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
      children: [
        // Personalized Snapshot & Hydration Hero Card
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [const Color(0xFF0E3D42), const Color(0xFF132638)]
                  : [const Color(0xFF0D7377), const Color(0xFF0F6B7A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          greeting,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          profile.hasBasicDetails
                              ? '${controller.activeSex.label} Profile • ${profile.selectedConditionIds.length} condition(s) tracked • ${controller.healthLogs.length} logs'
                              : 'Set height, blood group & health history for a tailored organ plan',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 12.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  FilledButton.tonalIcon(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white.withValues(alpha: 0.18),
                      foregroundColor: Colors.white,
                      visualDensity: VisualDensity.compact,
                    ),
                    onPressed: () =>
                        MedicalIdDialog.show(context, controller: controller),
                    icon: const Icon(Icons.badge_rounded, size: 16),
                    label: const Text(
                      'Medical ID',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Metric Chips Row
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _HeroChip(
                    icon: Icons.bloodtype_rounded,
                    label: 'Blood: ${profile.bloodGroup.label}',
                  ),
                  _HeroChip(
                    icon: Icons.monitor_weight_outlined,
                    label: profile.bmi != null
                        ? 'BMI ${profile.bmi!.toStringAsFixed(1)} (${profile.bmiCategory})'
                        : 'BMI: Not set',
                  ),
                  if (profile.zone2HeartRateRange != null)
                    _HeroChip(
                      icon: Icons.monitor_heart_outlined,
                      label:
                          'Zone-2 HR: ${profile.zone2HeartRateRange!.$1}–${profile.zone2HeartRateRange!.$2} bpm',
                    ),
                  _HeroChip(
                    icon: Icons.check_circle_outline_rounded,
                    label: '$doneCount exercise${doneCount == 1 ? '' : 's'} today',
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Daily Water Tracker inside Hero Card
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.water_drop_rounded,
                            color: Color(0xFF7DD3FC), size: 19),
                        const SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            'Hydration Today: $waterNow / $waterGoal glasses (${profile.dailyWaterLiters.toStringAsFixed(1)} L goal)',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          onPressed: controller.decrementWater,
                          icon: const Icon(Icons.remove_circle_outline_rounded,
                              color: Colors.white, size: 20),
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          onPressed: controller.incrementWater,
                          icon: const Icon(Icons.add_circle_rounded,
                              color: Color(0xFF7DD3FC), size: 22),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: waterPct,
                        minHeight: 7,
                        backgroundColor: Colors.white.withValues(alpha: 0.2),
                        color: const Color(0xFF7DD3FC),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Quick Setup Callout if profile empty
        if (!profile.hasBasicDetails) ...[
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(11),
                    decoration: BoxDecoration(
                      color: VitaTheme.primaryTeal.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.person_add_alt_1_rounded,
                      color: VitaTheme.primaryTeal,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Personalize Your Organ Atlas',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Add height, weight, blood group, and health history to unlock custom organ alerts, exercises & nutrition.',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: scheme.onSurface.withValues(alpha: 0.72),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: onEditProfile,
                    child: const Text('Set Up'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
        ] else ...[
          // Quick Action Buttons (PDF Report, Reminders, Record Vital, Edit Profile)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                onPressed: () async {
                  final msg = await controller.exportDoctorPdfReport();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(msg)));
                  }
                },
                icon: const Icon(Icons.picture_as_pdf_rounded, size: 17),
                label: const Text('Export PDF Report'),
              ),
              FilledButton.tonalIcon(
                onPressed: () => HealthLogDialog.show(
                  context,
                  controller: controller,
                  initialType: HealthLogType.bloodPressure,
                ),
                icon: const Icon(Icons.add_chart_rounded, size: 17),
                label: const Text('Record Vital'),
              ),
              OutlinedButton.icon(
                onPressed: onOpenReminders,
                icon: const Icon(Icons.notifications_active_outlined, size: 17),
                label: Text(
                  controller.activeRemindersCount > 0
                      ? 'Reminders (${controller.activeRemindersCount})'
                      : 'Set Reminders',
                ),
              ),
              OutlinedButton.icon(
                onPressed: onOpenSync,
                icon: const Icon(Icons.sync_rounded, size: 17),
                label: const Text('Sync Phone/PC'),
              ),
              OutlinedButton.icon(
                onPressed: onEditProfile,
                icon: const Icon(Icons.edit_rounded, size: 17),
                label: const Text('Edit Profile'),
              ),
            ],
          ),
          const SizedBox(height: 14),
        ],

        // Detected Custom History Keywords Banner
        if (plan.detectedCustomKeywords.isNotEmpty) ...[
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: VitaTheme.primaryTeal.withValues(alpha: isDark ? 0.18 : 0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: VitaTheme.primaryTeal.withValues(alpha: 0.25),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.auto_awesome_rounded,
                        size: 16, color: VitaTheme.primaryTeal),
                    SizedBox(width: 6),
                    Text(
                      'Detected from Your Health History Notes',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: VitaTheme.primaryTeal,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: plan.detectedCustomKeywords
                      .map(
                        (kw) => Chip(
                          visualDensity: VisualDensity.compact,
                          label: Text(kw, style: const TextStyle(fontSize: 11)),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
        ],

        // SECTION 1: Priority Organs For You
        _SectionTitle(
          icon: Icons.track_changes_rounded,
          title: 'Priority Organs For You',
          subtitle: 'Tailored to your conditions, notes, age & lifestyle',
          color: VitaTheme.primaryTeal,
        ),
        const SizedBox(height: 8),
        ...plan.priorityOrgans.map((rec) {
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () => _openOrgan(context, rec.organ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    SizedBox(
                      width: 60,
                      height: 60,
                      child: NetworkMedicalImage(
                        url: ImageCatalog.organUrl(rec.organ.id),
                        fallbackIcon: rec.organ.system.icon,
                        accentColor: rec.organ.system.color,
                        fit: BoxFit.contain,
                        backgroundColor: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            rec.organ.name,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          ...rec.reasons.take(2).map(
                                (r) => Padding(
                                  padding: const EdgeInsets.only(bottom: 2),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Icon(
                                        Icons.arrow_right_rounded,
                                        size: 16,
                                        color: rec.organ.system.color,
                                      ),
                                      Expanded(
                                        child: Text(
                                          r,
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: scheme.onSurface
                                                .withValues(alpha: 0.80),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded),
                  ],
                ),
              ),
            ),
          );
        }),
        const SizedBox(height: 12),

        // SECTION 2: Tailored Exercises For Your Conditions
        _SectionTitle(
          icon: Icons.fitness_center_rounded,
          title: 'Recommended Exercises For You',
          subtitle: 'Specific safe movements matched to your profile',
          color: VitaTheme.exerciseAmber,
        ),
        const SizedBox(height: 8),
        ...plan.tailoredExercises.map((rec) {
          final isDone = controller.isExerciseDoneToday(
            rec.organ.id,
            rec.exercise.name,
          );
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(9),
                        decoration: BoxDecoration(
                          color: (isDone
                                  ? VitaTheme.fruitGreen
                                  : VitaTheme.exerciseAmber)
                              .withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          isDone
                              ? Icons.check_circle_rounded
                              : Icons.directions_run_rounded,
                          color: isDone
                              ? VitaTheme.fruitGreen
                              : VitaTheme.exerciseAmber,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              rec.exercise.name,
                              style: const TextStyle(
                                fontSize: 14.8,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${rec.organ.name} • ${rec.exercise.formattedDuration} • ${rec.exercise.frequency}',
                              style: TextStyle(
                                fontSize: 11.8,
                                fontWeight: FontWeight.w700,
                                color: rec.organ.system.color,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rec.whyRecommended,
                    style: const TextStyle(
                      fontSize: 12.2,
                      fontWeight: FontWeight.w700,
                      color: VitaTheme.primaryTeal,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    rec.exercise.benefit,
                    style: TextStyle(
                      fontSize: 12.8,
                      height: 1.4,
                      color: scheme.onSurface.withValues(alpha: 0.84),
                    ),
                  ),
                  if (rec.safetyTip != null) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: VitaTheme.medicineIndigo
                            .withValues(alpha: isDark ? 0.18 : 0.08),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.shield_outlined,
                            size: 15,
                            color: VitaTheme.medicineIndigo,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Personal Safety Tip: ${rec.safetyTip!}',
                              style: TextStyle(
                                fontSize: 11.8,
                                fontWeight: FontWeight.w600,
                                color: scheme.onSurface.withValues(alpha: 0.85),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: VitaTheme.exerciseAmber,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () => ExerciseTimerDialog.show(
                            context,
                            exercise: rec.exercise,
                            organName: rec.organ.name,
                            onCompleted: () => controller.markExerciseCompleted(
                              organ: rec.organ,
                              exercise: rec.exercise,
                            ),
                          ),
                          icon: const Icon(Icons.timer_rounded, size: 17),
                          label: const Text('Start Guided Timer'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: () async {
                          await controller.markExerciseCompleted(
                            organ: rec.organ,
                            exercise: rec.exercise,
                          );
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Logged "${rec.exercise.name}" to your Health Log!',
                                ),
                              ),
                            );
                          }
                        },
                        icon: Icon(
                          isDone ? Icons.check_rounded : Icons.done_all_rounded,
                          size: 17,
                          color: isDone ? VitaTheme.fruitGreen : null,
                        ),
                        label: Text(isDone ? 'Done' : 'Log Done'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 12),

        // SECTION 3: Personalized Fruits & Nutrition Focus
        _SectionTitle(
          icon: Icons.eco_rounded,
          title: 'Daily Fruits & Diet Focus',
          subtitle: 'Chosen for your organs with smart drug/condition checks',
          color: VitaTheme.fruitGreen,
        ),
        const SizedBox(height: 8),
        ...plan.tailoredFruits.map((f) {
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 68,
                        height: 68,
                        child: NetworkMedicalImage(
                          url: ImageCatalog.fruitUrl(f.imageKey),
                          fallbackIcon: Icons.eco_rounded,
                          accentColor: VitaTheme.fruitGreen,
                          fit: BoxFit.cover,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              f.name,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              f.keyNutrients,
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: VitaTheme.fruitGreen,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              f.reason,
                              style: TextStyle(
                                fontSize: 12.2,
                                color: scheme.onSurface.withValues(alpha: 0.82),
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Tip: ${f.servingTip}',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: scheme.onSurface.withValues(alpha: 0.65),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (f.interactionNote != null) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: VitaTheme.alertRed
                            .withValues(alpha: isDark ? 0.18 : 0.08),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.warning_amber_rounded,
                            size: 16,
                            color: VitaTheme.alertRed,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              f.interactionNote!,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: isDark
                                    ? const Color(0xFFFCA5A5)
                                    : const Color(0xFF991B1B),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 12),

        // SECTION 4: Preventive Screenings Checklist
        _SectionTitle(
          icon: Icons.event_available_rounded,
          title: 'Preventive Checkups & Screenings',
          subtitle: 'Evidence-based checkups tailored to your age & sex',
          color: VitaTheme.medicineIndigo,
        ),
        const SizedBox(height: 8),
        ...plan.screenings.map((s) {
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor:
                    VitaTheme.medicineIndigo.withValues(alpha: 0.14),
                child: Icon(s.icon, color: VitaTheme.medicineIndigo, size: 20),
              ),
              title: Text(
                s.title,
                style:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
              ),
              subtitle: Text(
                '${s.cadence}\n${s.reason}',
                style: const TextStyle(fontSize: 12.2, height: 1.38),
              ),
              isThreeLine: true,
            ),
          );
        }),

        // SECTION 5: Key Personal Care Guardrails
        if (plan.safetyAlerts.isNotEmpty) ...[
          const SizedBox(height: 12),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.health_and_safety_rounded,
                          size: 19, color: VitaTheme.medicineIndigo),
                      SizedBox(width: 8),
                      Text(
                        'Personal Health Reminders',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ...plan.safetyAlerts.map(
                    (note) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 5),
                            child: Icon(Icons.circle,
                                size: 6, color: VitaTheme.medicineIndigo),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              note,
                              style: TextStyle(
                                fontSize: 12.5,
                                height: 1.4,
                                color: scheme.onSurface.withValues(alpha: 0.85),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 12),
        Center(
          child: TextButton.icon(
            onPressed: onOpenLog,
            icon: const Icon(Icons.history_rounded, size: 18),
            label: const Text('Open Full Vitals & Symptom Log'),
          ),
        ),
      ],
    );
  }
}

// =============================================================================
// TAB 2: MY PROFILE EDITOR (HEIGHT, WEIGHT, BLOOD GROUP, CONDITIONS, HISTORY)
// =============================================================================
class _ProfileEditorTab extends StatefulWidget {
  const _ProfileEditorTab({
    super.key,
    required this.controller,
    required this.onSaved,
  });

  final AtlasController controller;
  final VoidCallback onSaved;

  @override
  State<_ProfileEditorTab> createState() => _ProfileEditorTabState();
}

class _ProfileEditorTabState extends State<_ProfileEditorTab> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _ageCtrl;
  late final TextEditingController _heightCmCtrl;
  late final TextEditingController _heightFtCtrl;
  late final TextEditingController _heightInCtrl;
  late final TextEditingController _weightCtrl;
  late final TextEditingController _allergiesCtrl;
  late final TextEditingController _medsCtrl;
  late final TextEditingController _emergencyCtrl;
  late final TextEditingController _customHistoryCtrl;

  bool _useFeetInches = false;
  bool _useLbs = false;
  late BloodGroup _bloodGroup;
  late ActivityLevel _activityLevel;
  late SmokingStatus _smokingStatus;
  late DietPreference _dietPreference;
  late double _sleepHours;
  late Set<String> _selectedConditions;

  @override
  void initState() {
    super.initState();
    final p = widget.controller.healthProfile;
    _nameCtrl = TextEditingController(text: p.name);
    _ageCtrl = TextEditingController(text: p.age?.toString() ?? '');
    _heightCmCtrl = TextEditingController(
      text: p.heightCm != null ? p.heightCm!.toStringAsFixed(0) : '',
    );
    _heightFtCtrl = TextEditingController();
    _heightInCtrl = TextEditingController();
    if (p.heightCm != null) {
      final totalIn = p.heightCm! / 2.54;
      _heightFtCtrl.text = (totalIn ~/ 12).toString();
      _heightInCtrl.text = (totalIn % 12).round().toString();
    }
    _weightCtrl = TextEditingController(
      text: p.weightKg != null ? p.weightKg!.toStringAsFixed(1) : '',
    );
    _allergiesCtrl = TextEditingController(text: p.allergies);
    _medsCtrl = TextEditingController(text: p.currentMedications);
    _emergencyCtrl = TextEditingController(text: p.emergencyContact);
    _customHistoryCtrl = TextEditingController(text: p.customHealthHistory);

    _bloodGroup = p.bloodGroup;
    _activityLevel = p.activityLevel;
    _smokingStatus = p.smokingStatus;
    _dietPreference = p.dietPreference;
    _sleepHours = p.sleepHours;
    _selectedConditions = p.selectedConditionIds.toSet();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _ageCtrl.dispose();
    _heightCmCtrl.dispose();
    _heightFtCtrl.dispose();
    _heightInCtrl.dispose();
    _weightCtrl.dispose();
    _allergiesCtrl.dispose();
    _medsCtrl.dispose();
    _emergencyCtrl.dispose();
    _customHistoryCtrl.dispose();
    super.dispose();
  }

  double? _parsedHeightCm() {
    if (_useFeetInches) {
      final ft = double.tryParse(_heightFtCtrl.text.trim()) ?? 0;
      final inch = double.tryParse(_heightInCtrl.text.trim()) ?? 0;
      if (ft <= 0 && inch <= 0) return null;
      return ((ft * 12) + inch) * 2.54;
    }
    final cm = double.tryParse(_heightCmCtrl.text.trim());
    return (cm != null && cm > 50) ? cm : null;
  }

  double? _parsedWeightKg() {
    final raw = double.tryParse(_weightCtrl.text.trim());
    if (raw == null || raw <= 10) return null;
    return _useLbs ? raw * 0.45359237 : raw;
  }

  void _switchHeightUnit(bool toFeet) {
    if (_useFeetInches == toFeet) return;
    final currentCm = _parsedHeightCm();
    setState(() {
      _useFeetInches = toFeet;
      if (currentCm != null) {
        if (toFeet) {
          final totalIn = currentCm / 2.54;
          _heightFtCtrl.text = (totalIn ~/ 12).toString();
          _heightInCtrl.text = (totalIn % 12).round().toString();
        } else {
          _heightCmCtrl.text = currentCm.round().toString();
        }
      }
    });
  }

  void _switchWeightUnit(bool toLbs) {
    if (_useLbs == toLbs) return;
    final currentKg = _parsedWeightKg();
    setState(() {
      _useLbs = toLbs;
      if (currentKg != null) {
        _weightCtrl.text = toLbs
            ? (currentKg / 0.45359237).toStringAsFixed(1)
            : currentKg.toStringAsFixed(1);
      }
    });
  }

  Future<void> _saveProfile() async {
    final age = int.tryParse(_ageCtrl.text.trim());
    final heightCm = _parsedHeightCm();
    final weightKg = _parsedWeightKg();

    final updated = UserHealthProfile(
      name: _nameCtrl.text.trim(),
      age: (age != null && age >= 1 && age <= 120) ? age : null,
      heightCm: heightCm,
      weightKg: weightKg,
      bloodGroup: _bloodGroup,
      activityLevel: _activityLevel,
      smokingStatus: _smokingStatus,
      sleepHours: _sleepHours,
      dietPreference: _dietPreference,
      allergies: _allergiesCtrl.text.trim(),
      currentMedications: _medsCtrl.text.trim(),
      emergencyContact: _emergencyCtrl.text.trim(),
      selectedConditionIds: _selectedConditions.toList(),
      customHealthHistory: _customHistoryCtrl.text.trim(),
    );

    await widget.controller.updateHealthProfile(updated);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Health profile saved! Your personalized plan has been updated.',
          ),
        ),
      );
      widget.onSaved();
    }
  }

  @override
  Widget build(BuildContext context) {
    final previewProfile = UserHealthProfile(
      heightCm: _parsedHeightCm(),
      weightKg: _parsedWeightKg(),
      bloodGroup: _bloodGroup,
    );
    final availableConditions =
        PersonalizationEngine.conditionsForSex(widget.controller.activeSex);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 36),
      children: [
        // Privacy Note
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: VitaTheme.fruitGreen.withValues(alpha: isDark ? 0.16 : 0.09),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            children: [
              Icon(Icons.lock_outline_rounded,
                  size: 16, color: VitaTheme.fruitGreen),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  '100% Private: All personal health details stay stored locally on your device only.',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: VitaTheme.fruitGreen,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // 1. Basic Body Metrics
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Basic Details & Body Metrics',
                  style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: _nameCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Your Name',
                          hintText: 'e.g. Rajesh',
                          prefixIcon: Icon(Icons.person_outline_rounded),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _ageCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Age',
                          hintText: '34',
                          suffixText: 'yrs',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Height Row with cm / ft+in toggle
                Row(
                  children: [
                    const Text(
                      'Height',
                      style:
                          TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                    ),
                    const Spacer(),
                    SegmentedButton<bool>(
                      style: const ButtonStyle(
                        visualDensity: VisualDensity.compact,
                      ),
                      segments: const [
                        ButtonSegment(value: false, label: Text('cm')),
                        ButtonSegment(value: true, label: Text('ft / in')),
                      ],
                      selected: {_useFeetInches},
                      onSelectionChanged: (s) => _switchHeightUnit(s.first),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (!_useFeetInches)
                  TextField(
                    controller: _heightCmCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'Height (cm)',
                      hintText: 'e.g. 172',
                      suffixText: 'cm',
                    ),
                  )
                else
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _heightFtCtrl,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setState(() {}),
                          decoration: const InputDecoration(
                            labelText: 'Feet',
                            hintText: '5',
                            suffixText: 'ft',
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _heightInCtrl,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setState(() {}),
                          decoration: const InputDecoration(
                            labelText: 'Inches',
                            hintText: '8',
                            suffixText: 'in',
                          ),
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 12),

                // Weight Row with kg / lbs toggle
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _weightCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          labelText: 'Weight',
                          hintText: _useLbs ? 'e.g. 160' : 'e.g. 72',
                          suffixText: _useLbs ? 'lbs' : 'kg',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    SegmentedButton<bool>(
                      style: const ButtonStyle(
                        visualDensity: VisualDensity.compact,
                      ),
                      segments: const [
                        ButtonSegment(value: false, label: Text('kg')),
                        ButtonSegment(value: true, label: Text('lbs')),
                      ],
                      selected: {_useLbs},
                      onSelectionChanged: (s) => _switchWeightUnit(s.first),
                    ),
                  ],
                ),

                // Live BMI Indicator Pill
                if (previewProfile.bmi != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: previewProfile.bmiColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: previewProfile.bmiColor.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.speed_rounded,
                          color: previewProfile.bmiColor,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Calculated BMI: ${previewProfile.bmi!.toStringAsFixed(1)} — ${previewProfile.bmiCategory}',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: previewProfile.bmiColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // 2. Blood Group & Compatibility
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.bloodtype_rounded,
                        color: VitaTheme.alertRed, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Blood Group',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: BloodGroup.values.map((bg) {
                    final selected = _bloodGroup == bg;
                    return ChoiceChip(
                      label: Text(
                        bg.label,
                        style: TextStyle(
                          fontWeight:
                              selected ? FontWeight.w800 : FontWeight.w600,
                        ),
                      ),
                      selected: selected,
                      selectedColor: VitaTheme.alertRed.withValues(alpha: 0.2),
                      onSelected: (_) => setState(() => _bloodGroup = bg),
                    );
                  }).toList(),
                ),
                if (_bloodGroup != BloodGroup.unknown) ...[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: VitaTheme.alertRed.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Blood Compatibility (${_bloodGroup.label}):\n'
                      '• Can receive red cells from: ${_bloodGroup.canReceiveFrom}\n'
                      '• Can donate red cells to: ${_bloodGroup.canDonateTo}',
                      style: const TextStyle(fontSize: 12, height: 1.45),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // 3. Health Conditions & Custom History
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Health Conditions & Medical History',
                  style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  'Select any conditions you manage — VitaAtlas will prioritize those organs, safe exercises & fruits.',
                  style: TextStyle(
                    fontSize: 12.2,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.68),
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: availableConditions.map((cond) {
                    final selected = _selectedConditions.contains(cond.id);
                    return FilterChip(
                      avatar: Icon(cond.icon, size: 16),
                      label: Text(cond.label,
                          style: const TextStyle(fontSize: 12)),
                      selected: selected,
                      onSelected: (v) {
                        setState(() {
                          if (v) {
                            _selectedConditions.add(cond.id);
                          } else {
                            _selectedConditions.remove(cond.id);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _customHistoryCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText:
                        'Other Health History, Symptoms or Surgeries (Free Text)',
                    hintText:
                        'e.g. seasonal sinus allergies, gallstones, knee stiffness, anemia, snoring, family heart history…',
                    alignLabelWithHint: true,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // 4. Lifestyle Habits
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Lifestyle & Daily Habits',
                  style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Activity Level',
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: ActivityLevel.values.map((lvl) {
                    return ChoiceChip(
                      label: Text(lvl.label),
                      selected: _activityLevel == lvl,
                      onSelected: (_) => setState(() => _activityLevel = lvl),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text(
                      'Average Sleep',
                      style:
                          TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
                    ),
                    const Spacer(),
                    Text(
                      '${_sleepHours.toStringAsFixed(1)} hrs / night',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: VitaTheme.primaryTeal,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: _sleepHours,
                  min: 4.0,
                  max: 10.0,
                  divisions: 12,
                  label: '${_sleepHours.toStringAsFixed(1)} hrs',
                  onChanged: (v) => setState(() => _sleepHours = v),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Smoking Status',
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: SmokingStatus.values.map((st) {
                    return ChoiceChip(
                      label: Text(st.label),
                      selected: _smokingStatus == st,
                      onSelected: (_) => setState(() => _smokingStatus = st),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Diet Preference',
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: DietPreference.values.map((dp) {
                    return ChoiceChip(
                      label: Text(dp.label),
                      selected: _dietPreference == dp,
                      onSelected: (_) => setState(() => _dietPreference = dp),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // 5. Allergies, Current Medications & Emergency Contact
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Medical ID: Allergies, Medications & Emergency Contact',
                  style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _allergiesCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Allergies',
                    hintText: 'e.g. Penicillin, Peanuts, Pollen',
                    prefixIcon: Icon(Icons.warning_amber_rounded),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _medsCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Current Regular Medications',
                    hintText: 'e.g. Atorvastatin, Metformin, Levothyroxine',
                    prefixIcon: Icon(Icons.medication_outlined),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _emergencyCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Emergency Contact (Name & Phone)',
                    hintText: 'e.g. Priya — +1 555-0199',
                    prefixIcon: Icon(Icons.contact_phone_outlined),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Save Profile Primary Button
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: _saveProfile,
            icon: const Icon(Icons.save_rounded),
            label: const Text(
              'Save Profile & Update My Personalized Plan',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
          ),
        ),
      ],
    );
  }
}

// =============================================================================
// TAB 3: DAILY REMINDERS (LOCAL WATER, MEDICINE & EXERCISE NOTIFICATIONS)
// =============================================================================
class _RemindersTab extends StatelessWidget {
  const _RemindersTab({required this.controller});
  final AtlasController controller;

  @override
  Widget build(BuildContext context) {
    final reminders = controller.reminders;
    final activeCount = controller.activeRemindersCount;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
      children: [
        // Top Notification Status & Test Banner
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: VitaTheme.primaryTeal.withValues(alpha: isDark ? 0.22 : 0.09),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: VitaTheme.primaryTeal.withValues(alpha: 0.35),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.notifications_active_rounded,
                    color: VitaTheme.primaryTeal,
                    size: 22,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Daily Reminders for ${controller.activeMember.displayName}',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          '$activeCount active daily alert${activeCount == 1 ? '' : 's'} • Scheduled locally on-device (persists across phone restarts)',
                          style: TextStyle(
                            fontSize: 12,
                            color: scheme.onSurface.withValues(alpha: 0.72),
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
                runSpacing: 8,
                children: [
                  FilledButton.icon(
                    onPressed: () => ReminderEditorDialog.show(
                      context,
                      controller: controller,
                      initialCategory: ReminderCategory.water,
                    ),
                    icon: const Icon(Icons.add_alarm_rounded, size: 17),
                    label: const Text('New Reminder'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () async {
                      final msg = await controller.sendTestNotification();
                      if (context.mounted) {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(SnackBar(content: Text(msg)));
                      }
                    },
                    icon: const Icon(Icons.send_rounded, size: 16),
                    label: const Text('Send Test Notification'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Quick-Add Preset Pills
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ReminderCategory.values.map((cat) {
            return ActionChip(
              avatar: Icon(cat.icon, size: 16, color: cat.color),
              label: Text(
                '+ ${cat.label}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: cat.color,
                ),
              ),
              side: BorderSide(color: cat.color.withValues(alpha: 0.35)),
              onPressed: () => ReminderEditorDialog.show(
                context,
                controller: controller,
                initialCategory: cat,
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),

        if (reminders.isEmpty)
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Icon(
                    Icons.notifications_none_rounded,
                    size: 40,
                    color: scheme.onSurface.withValues(alpha: 0.35),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'No reminders yet',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Add daily hydration, medicine, or exercise alerts above.',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: scheme.onSurface.withValues(alpha: 0.65),
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          ...reminders.map((rem) {
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: rem.category.color.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(rem.category.icon, color: rem.category.color),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              InkWell(
                                borderRadius: BorderRadius.circular(8),
                                onTap: () async {
                                  final picked = await showTimePicker(
                                    context: context,
                                    initialTime: TimeOfDay(
                                      hour: rem.hour,
                                      minute: rem.minute,
                                    ),
                                  );
                                  if (picked != null) {
                                    await controller.updateReminderTime(
                                      rem.id,
                                      picked.hour,
                                      picked.minute,
                                    );
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: rem.category.color
                                        .withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.access_time_rounded,
                                        size: 13,
                                        color: rem.category.color,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        rem.formattedTime,
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w800,
                                          color: rem.category.color,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                rem.category.label,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: scheme.onSurface.withValues(alpha: 0.55),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(
                            rem.title,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            rem.body,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: scheme.onSurface.withValues(alpha: 0.72),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Switch(
                          value: rem.enabled,
                          onChanged: (v) async {
                            final ok = await controller.toggleReminder(rem.id, v);
                            if (context.mounted && v && !ok) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Please allow Notifications in Android Settings so reminders can ring.',
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          tooltip: 'Delete reminder',
                          onPressed: () => controller.deleteReminder(rem.id),
                          icon: Icon(
                            Icons.delete_outline_rounded,
                            size: 18,
                            color: scheme.onSurface.withValues(alpha: 0.45),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }
}

// =============================================================================
// TAB 4: HEALTH LOG (VITALS, SYMPTOM JOURNAL & WORKOUT RECORDER)
// =============================================================================
class _HealthLogTab extends StatefulWidget {
  const _HealthLogTab({required this.controller});
  final AtlasController controller;

  @override
  State<_HealthLogTab> createState() => _HealthLogTabState();
}

class _HealthLogTabState extends State<_HealthLogTab> {
  HealthLogType? _filterType;

  String _formatDate(DateTime dt) {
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
    final allLogs = widget.controller.healthLogs;
    final filtered = _filterType == null
        ? allLogs
        : allLogs.where((e) => e.type == _filterType).toList();

    final bpLogs =
        allLogs.where((e) => e.type == HealthLogType.bloodPressure).toList();
    final sugarLogs =
        allLogs.where((e) => e.type == HealthLogType.bloodSugar).toList();
    final weightLogs =
        allLogs.where((e) => e.type == HealthLogType.weight).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
      children: [
        // Quick Record Action Grid + PDF Report Export
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Quick Record Vitals, Symptoms & Exercises',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Export PDF Doctor Report',
                      onPressed: () async {
                        final msg =
                            await widget.controller.exportDoctorPdfReport();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context)
                              .showSnackBar(SnackBar(content: Text(msg)));
                        }
                      },
                      icon: const Icon(
                        Icons.picture_as_pdf_rounded,
                        color: VitaTheme.alertRed,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Copy Text Summary',
                      onPressed: () async {
                        final text = widget.controller.buildDoctorSummary();
                        await Clipboard.setData(ClipboardData(text: text));
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Doctor Visit Summary copied to clipboard!',
                              ),
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.copy_all_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: HealthLogType.values.map((t) {
                    return ActionChip(
                      avatar: Icon(t.icon, size: 16, color: t.color),
                      label: Text(
                        '+ ${t.label}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: t.color,
                        ),
                      ),
                      side: BorderSide(color: t.color.withValues(alpha: 0.35)),
                      onPressed: () => HealthLogDialog.show(
                        context,
                        controller: widget.controller,
                        initialType: t,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Automatic Visual Trend Sparklines
        VitalsTrendSparkline(
          entries: bpLogs,
          color: HealthLogType.bloodPressure.color,
          label: 'Blood Pressure (Sys / Dia)',
          unit: 'mmHg',
        ),
        VitalsTrendSparkline(
          entries: sugarLogs,
          color: HealthLogType.bloodSugar.color,
          label: 'Blood Sugar',
          unit: 'mg/dL',
        ),
        VitalsTrendSparkline(
          entries: weightLogs,
          color: HealthLogType.weight.color,
          label: 'Body Weight',
          unit: 'kg',
        ),

        // Filter Chips
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text('All (${allLogs.length})'),
                  selected: _filterType == null,
                  onSelected: (_) => setState(() => _filterType = null),
                ),
              ),
              ...HealthLogType.values.map((t) {
                final cnt = allLogs.where((e) => e.type == t).length;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text('${t.label} ($cnt)'),
                    selected: _filterType == t,
                    onSelected: (_) => setState(
                      () => _filterType = _filterType == t ? null : t,
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 10),

        // Timeline Entries
        if (filtered.isEmpty)
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Icon(
                    Icons.monitor_heart_outlined,
                    size: 42,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.35),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'No health entries recorded yet',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Tap any "+ Record" pill above to track blood pressure, glucose, weight, symptoms, or completed exercises.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.65),
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          ...filtered.map((entry) {
            final relatedOrgan = entry.relatedOrganId != null
                ? OrgansRepository.byId(entry.relatedOrganId!)
                : null;
            return Card(
              margin: const EdgeInsets.only(bottom: 9),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                leading: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: entry.type.color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(entry.type.icon, color: entry.type.color),
                ),
                title: Row(
                  children: [
                    Expanded(
                      child: Text(
                        entry.title,
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    if (entry.formattedReading.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: entry.type.color.withValues(alpha: 0.13),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          entry.formattedReading,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: entry.type.color,
                          ),
                        ),
                      ),
                  ],
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 3),
                    Text(
                      '${_formatDate(entry.timestamp)}'
                      '${entry.severity != null && entry.severity != entry.formattedReading ? ' • ${entry.severity}' : ''}'
                      '${relatedOrgan != null ? ' • ${relatedOrgan.name}' : ''}',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: 0.62),
                      ),
                    ),
                    if (entry.notes.trim().isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        entry.notes.trim(),
                        style: const TextStyle(fontSize: 12.5),
                      ),
                    ],
                  ],
                ),
                trailing: IconButton(
                  tooltip: 'Delete entry',
                  onPressed: () => widget.controller.deleteHealthLog(entry.id),
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    size: 19,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.45),
                  ),
                ),
              ),
            );
          }),
      ],
    );
  }
}

class _HeroChip extends StatelessWidget {
  const _HeroChip({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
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

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 11.8,
                  color: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: 0.62),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
