import 'package:material_ui/material_ui.dart';
import '../data/image_catalog.dart';
import '../models/organ_models.dart';
import '../state/atlas_controller.dart';
import '../theme/vita_theme.dart';
import '../widgets/exercise_timer_dialog.dart';
import '../widgets/male_female_toggle.dart';
import '../widgets/network_medical_image.dart';

class OrganDetailScreen extends StatelessWidget {
  const OrganDetailScreen({
    super.key,
    required this.controller,
    required this.organ,
  });

  final AtlasController controller;
  final OrganInfo organ;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final activeOrgan = organ.isVisibleFor(controller.activeSex)
            ? organ
            : controller.selectedOrgan;
        final isSaved = controller.isBookmarked(activeOrgan.id);

        return Scaffold(
          appBar: AppBar(
            title: Text(activeOrgan.name),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 4),
                child: MaleFemaleToggle(
                  activeSex: controller.activeSex,
                  onChanged: controller.setSex,
                  compact: true,
                ),
              ),
              IconButton(
                tooltip: isSaved ? 'Remove Bookmark' : 'Save Organ',
                onPressed: () => controller.toggleBookmark(activeOrgan.id),
                icon: Icon(
                  isSaved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: isSaved ? VitaTheme.primaryTeal : null,
                ),
              ),
            ],
          ),
          body: OrganDetailPanel(
            controller: controller,
            organ: activeOrgan,
            showTopHeaderBar: false,
          ),
        );
      },
    );
  }
}

class OrganDetailPanel extends StatefulWidget {
  const OrganDetailPanel({
    super.key,
    required this.controller,
    required this.organ,
    this.showTopHeaderBar = true,
  });

  final AtlasController controller;
  final OrganInfo organ;
  final bool showTopHeaderBar;

  @override
  State<OrganDetailPanel> createState() => _OrganDetailPanelState();
}

class _OrganDetailPanelState extends State<OrganDetailPanel>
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

  @override
  Widget build(BuildContext context) {
    final organ = widget.organ;
    final sex = widget.controller.activeSex;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scheme = Theme.of(context).colorScheme;
    final isSaved = widget.controller.isBookmarked(organ.id);
    final sexColor = VitaTheme.sexColor(sex, dark: isDark);

    return Column(
      children: [
        // Top compact hero card with internet anatomical image + quick metadata
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF121F27) : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: organ.system.color.withValues(alpha: 0.24),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 118,
                  height: 118,
                  child: NetworkMedicalImage(
                    url: ImageCatalog.organUrl(organ.id),
                    fallbackIcon: organ.system.icon,
                    accentColor: organ.system.color,
                    fit: BoxFit.contain,
                    backgroundColor: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    caption: '${organ.name} — ${organ.imageCaption}',
                    allowFullscreen: true,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          _BadgePill(
                            icon: organ.system.icon,
                            label: organ.system.label,
                            color: organ.system.color,
                          ),
                          if (organ.visibility != OrganVisibility.both)
                            _BadgePill(
                              icon: sex.icon,
                              label: '${sex.label}-Specific',
                              color: sexColor,
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              organ.name,
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.3,
                              ),
                            ),
                          ),
                          if (widget.showTopHeaderBar)
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              tooltip:
                                  isSaved ? 'Remove Bookmark' : 'Save Organ',
                              onPressed: () =>
                                  widget.controller.toggleBookmark(organ.id),
                              icon: Icon(
                                isSaved
                                    ? Icons.bookmark_rounded
                                    : Icons.bookmark_border_rounded,
                                color: isSaved ? VitaTheme.primaryTeal : null,
                              ),
                            ),
                        ],
                      ),
                      Text(
                        organ.latinName,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontStyle: FontStyle.italic,
                          color: scheme.onSurface.withValues(alpha: 0.62),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(
                            Icons.place_outlined,
                            size: 14,
                            color: organ.system.color,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              organ.location,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: scheme.onSurface.withValues(alpha: 0.80),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // 5-Tab Navigation Bar
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: isDark
                ? const Color(0xFF101C24)
                : Colors.teal.withValues(alpha: 0.07),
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
            tabs: const [
              Tab(text: 'Overview'),
              Tab(text: 'Diseases'),
              Tab(text: 'Fruits & Diet'),
              Tab(text: 'Medicines'),
              Tab(text: 'Exercises'),
            ],
          ),
        ),

        // Tab Contents
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _OverviewTab(
                organ: organ,
                sex: sex,
                personalReasons: widget.controller.personalReasonsForOrgan(organ),
              ),
              _DiseasesTab(organ: organ),
              _FruitsNutritionTab(organ: organ),
              _MedicinesTab(organ: organ),
              _ExercisesTab(organ: organ, controller: widget.controller),
            ],
          ),
        ),
      ],
    );
  }
}

class _OverviewTab extends StatelessWidget {
  const _OverviewTab({
    required this.organ,
    required this.sex,
    required this.personalReasons,
  });

  final OrganInfo organ;
  final BiologicalSex sex;
  final List<String> personalReasons;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scheme = Theme.of(context).colorScheme;
    final sexColor = VitaTheme.sexColor(sex, dark: isDark);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
      children: [
        if (personalReasons.isNotEmpty) ...[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: VitaTheme.primaryTeal.withValues(alpha: isDark ? 0.22 : 0.10),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: VitaTheme.primaryTeal.withValues(alpha: 0.42),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.auto_awesome_rounded,
                      size: 18,
                      color: VitaTheme.primaryTeal,
                    ),
                    SizedBox(width: 7),
                    Text(
                      'Personalized For Your Health Profile',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: VitaTheme.primaryTeal,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ...personalReasons.map(
                  (r) => _BulletItem(
                    text: r,
                    color: VitaTheme.primaryTeal,
                    icon: Icons.check_circle_outline_rounded,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
        // Metrics banner
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            color: organ.system.color.withValues(alpha: isDark ? 0.16 : 0.09),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Icon(Icons.straighten_rounded,
                  size: 18, color: organ.system.color),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  organ.avgMetrics,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Clinical summary
        _SectionCard(
          title: 'Anatomical Overview',
          icon: Icons.biotech_rounded,
          accent: organ.system.color,
          child: Text(
            organ.summary,
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: scheme.onSurface.withValues(alpha: 0.88),
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Dynamic Male / Female Clinical Insight Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: sexColor.withValues(alpha: isDark ? 0.16 : 0.09),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: sexColor.withValues(alpha: 0.35)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(sex.icon, color: sexColor, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    '${sex.label} Health Insight',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w800,
                      color: sexColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                organ.sexNoteFor(sex),
                style: TextStyle(
                  fontSize: 13.5,
                  height: 1.48,
                  color: scheme.onSurface.withValues(alpha: 0.90),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Primary functions
        _SectionCard(
          title: 'Key Physiological Functions',
          icon: Icons.hub_rounded,
          accent: VitaTheme.primaryTeal,
          child: Column(
            children: organ.keyFunctions
                .map(
                  (fn) => _BulletItem(
                    text: fn,
                    color: VitaTheme.primaryTeal,
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 12),

        // Daily protection habits
        _SectionCard(
          title: 'Daily Protection Habits',
          icon: Icons.verified_user_rounded,
          accent: VitaTheme.fruitGreen,
          child: Column(
            children: organ.healthyHabits
                .map(
                  (h) => _BulletItem(
                    text: h,
                    color: VitaTheme.fruitGreen,
                    icon: Icons.check_circle_outline_rounded,
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _DiseasesTab extends StatelessWidget {
  const _DiseasesTab({required this.organ});
  final OrganInfo organ;

  Color _severityColor(String severity) {
    return switch (severity.toLowerCase()) {
      'urgent' => VitaTheme.alertRed,
      'chronic' => VitaTheme.medicineIndigo,
      _ => VitaTheme.exerciseAmber,
    };
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scheme = Theme.of(context).colorScheme;

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
      itemCount: organ.diseases.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final d = organ.diseases[index];
        final sevColor = _severityColor(d.severity);

        return Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        d.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _BadgePill(
                      icon: d.severity == 'Urgent'
                          ? Icons.warning_amber_rounded
                          : Icons.medical_information_rounded,
                      label: d.severity,
                      color: sevColor,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  d.summary,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.45,
                    color: scheme.onSurface.withValues(alpha: 0.85),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Key Symptoms',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 6),
                ...d.symptoms.map(
                  (s) => _BulletItem(text: s, color: sevColor),
                ),
                const SizedBox(height: 10),

                // Red-flag emergency alert box
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color:
                        VitaTheme.alertRed.withValues(alpha: isDark ? 0.18 : 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: VitaTheme.alertRed.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.emergency_rounded,
                        color: VitaTheme.alertRed,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'When to seek urgent care: ${d.redFlags}',
                          style: TextStyle(
                            fontSize: 12.5,
                            height: 1.4,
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
                const SizedBox(height: 10),

                // Prevention box
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.shield_outlined,
                      size: 17,
                      color: VitaTheme.fruitGreen,
                    ),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        'Prevention: ${d.prevention}',
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.4,
                          color: scheme.onSurface.withValues(alpha: 0.82),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _FruitsNutritionTab extends StatelessWidget {
  const _FruitsNutritionTab({required this.organ});
  final OrganInfo organ;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            'Top Protective Fruits for ${organ.name}',
            style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
          ),
        ),
        ...organ.fruits.map((fruit) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 88,
                    height: 88,
                    child: NetworkMedicalImage(
                      url: ImageCatalog.fruitUrl(fruit.imageKey),
                      fallbackIcon: Icons.eco_rounded,
                      accentColor: VitaTheme.fruitGreen,
                      fit: BoxFit.cover,
                      borderRadius: BorderRadius.circular(14),
                      caption: '${fruit.name} — ${fruit.keyNutrients}',
                      allowFullscreen: true,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          fruit.name,
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: VitaTheme.fruitGreen.withValues(alpha: 0.13),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            fruit.keyNutrients,
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: VitaTheme.fruitGreen,
                            ),
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          fruit.benefit,
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.42,
                            color: scheme.onSurface.withValues(alpha: 0.86),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Serving tip: ${fruit.servingTip}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: scheme.onSurface.withValues(alpha: 0.68),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 4),
        _SectionCard(
          title: 'Nutrition Guidelines',
          icon: Icons.restaurant_menu_rounded,
          accent: VitaTheme.fruitGreen,
          child: Column(
            children: organ.nutritionTips
                .map((t) => _BulletItem(text: t, color: VitaTheme.fruitGreen))
                .toList(),
          ),
        ),
        const SizedBox(height: 12),
        _SectionCard(
          title: 'Foods & Habits to Limit',
          icon: Icons.block_rounded,
          accent: VitaTheme.alertRed,
          child: Column(
            children: organ.avoidList
                .map(
                  (a) => _BulletItem(
                    text: a,
                    color: VitaTheme.alertRed,
                    icon: Icons.remove_circle_outline_rounded,
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _MedicinesTab extends StatelessWidget {
  const _MedicinesTab({required this.organ});
  final OrganInfo organ;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
      children: [
        // Clinical Safety Notice Banner
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color:
                VitaTheme.medicineIndigo.withValues(alpha: isDark ? 0.22 : 0.09),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: VitaTheme.medicineIndigo.withValues(alpha: 0.35),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.verified_rounded,
                color: VitaTheme.medicineIndigo,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Doctor-Approved Evidence Reference: These standard medication classes reflect clinical medical guidelines for educational awareness. Always consult a licensed physician or pharmacist before starting, adjusting, or stopping any medication.',
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.42,
                    fontWeight: FontWeight.w600,
                    color: scheme.onSurface.withValues(alpha: 0.90),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ...organ.medicines.map((med) {
          final isRx = med.rxStatus.contains('Rx');
          final pillColor =
              isRx ? VitaTheme.medicineIndigo : VitaTheme.primaryTeal;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          med.drugClass,
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      _BadgePill(
                        icon: isRx
                            ? Icons.medication_rounded
                            : Icons.local_pharmacy_rounded,
                        label: med.rxStatus,
                        color: pillColor,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: pillColor.withValues(alpha: isDark ? 0.16 : 0.08),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'Common Examples: ${med.examples}',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : pillColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    med.purpose,
                    style: TextStyle(
                      fontSize: 13.5,
                      height: 1.45,
                      color: scheme.onSurface.withValues(alpha: 0.88),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.medical_services_outlined,
                        size: 16,
                        color: VitaTheme.medicineIndigo,
                      ),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          'Doctor Guidance: ${med.doctorGuidance}',
                          style: TextStyle(
                            fontSize: 12.5,
                            height: 1.42,
                            fontWeight: FontWeight.w600,
                            color: scheme.onSurface.withValues(alpha: 0.78),
                          ),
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

class _ExercisesTab extends StatelessWidget {
  const _ExercisesTab({
    required this.organ,
    required this.controller,
  });
  final OrganInfo organ;
  final AtlasController controller;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
      itemCount: organ.exercises.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final ex = organ.exercises[index];
        final doneToday = controller.isExerciseDoneToday(organ.id, ex.name);
        return Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: (doneToday
                                ? VitaTheme.fruitGreen
                                : VitaTheme.exerciseAmber)
                            .withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        doneToday
                            ? Icons.check_circle_rounded
                            : Icons.directions_run_rounded,
                        color: doneToday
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
                            ex.name,
                            style: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${ex.category} • ${ex.formattedDuration} • ${ex.frequency}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: scheme.onSurface.withValues(alpha: 0.65),
                            ),
                          ),
                        ],
                      ),
                    ),
                    _BadgePill(
                      icon: Icons.bolt_rounded,
                      label: doneToday ? 'Done Today' : ex.difficulty,
                      color: doneToday
                          ? VitaTheme.fruitGreen
                          : VitaTheme.exerciseAmber,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  ex.benefit,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.45,
                    color: scheme.onSurface.withValues(alpha: 0.88),
                  ),
                ),
                const SizedBox(height: 12),
                ...ex.steps.asMap().entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 7),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 22,
                          height: 22,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color:
                                VitaTheme.exerciseAmber.withValues(alpha: 0.16),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${entry.key + 1}',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: VitaTheme.exerciseAmber,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            entry.value,
                            style: TextStyle(
                              fontSize: 13,
                              height: 1.4,
                              color: scheme.onSurface.withValues(alpha: 0.85),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: VitaTheme.exerciseAmber,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => ExerciseTimerDialog.show(
                      context,
                      exercise: ex,
                      organName: organ.name,
                      onCompleted: () => controller.markExerciseCompleted(
                        organ: organ,
                        exercise: ex,
                      ),
                    ),
                    icon: const Icon(Icons.timer_rounded, size: 18),
                    label: Text(
                      'Start Guided Timer (${ex.formattedDuration})',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.accent,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Color accent;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 19, color: accent),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }
}

class _BulletItem extends StatelessWidget {
  const _BulletItem({
    required this.text,
    required this.color,
    this.icon = Icons.circle,
  });

  final String text;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final isDot = icon == Icons.circle;
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: isDot ? 6 : 2),
            child: Icon(icon, size: isDot ? 7 : 16, color: color),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13.2,
                height: 1.42,
                color: Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withValues(alpha: 0.86),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgePill extends StatelessWidget {
  const _BadgePill({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
