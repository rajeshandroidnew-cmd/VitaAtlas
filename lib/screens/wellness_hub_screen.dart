import 'package:material_ui/material_ui.dart';
import '../data/image_catalog.dart';
import '../models/organ_models.dart';
import '../state/atlas_controller.dart';
import '../theme/vita_theme.dart';
import '../widgets/exercise_timer_dialog.dart';
import '../widgets/network_medical_image.dart';
import 'organ_detail_screen.dart';

class WellnessHubScreen extends StatefulWidget {
  const WellnessHubScreen({
    super.key,
    required this.controller,
  });

  final AtlasController controller;

  @override
  State<WellnessHubScreen> createState() => _WellnessHubScreenState();
}

class _WellnessHubScreenState extends State<WellnessHubScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  String _selectedExerciseCategory = 'All';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _openOrganDetail(OrganInfo organ) {
    widget.controller.selectOrgan(organ.id);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => OrganDetailScreen(
          controller: widget.controller,
          organ: organ,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scheme = Theme.of(context).colorScheme;
    final fruits = widget.controller.aggregatedFruits;
    final allExercises = widget.controller.allExercises;
    final categories = <String>{
      'All',
      ...allExercises.map((e) => e.exercise.category),
    }.toList();

    final visibleExercises = _selectedExerciseCategory == 'All'
        ? allExercises
        : allExercises
            .where((e) => e.exercise.category == _selectedExerciseCategory)
            .toList();

    return Column(
      children: [
        Container(
          margin: const EdgeInsets.fromLTRB(16, 6, 16, 8),
          decoration: BoxDecoration(
            color: isDark
                ? const Color(0xFF101C24)
                : Colors.teal.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(14),
          ),
          child: TabBar(
            controller: _tabController,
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
              Tab(text: 'Fruits & Foods'),
              Tab(text: 'Exercises'),
              Tab(text: 'Emergency Signs'),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              // TAB 1: Fruits Directory with Real Internet Photos
              ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                itemCount: fruits.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final f = fruits[index];
                  return Card(
                    margin: EdgeInsets.zero,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 80,
                                height: 80,
                                child: NetworkMedicalImage(
                                  url: ImageCatalog.fruitUrl(f.imageKey),
                                  fallbackIcon: Icons.eco_rounded,
                                  accentColor: VitaTheme.fruitGreen,
                                  fit: BoxFit.cover,
                                  borderRadius: BorderRadius.circular(14),
                                  caption:
                                      '${f.displayName} — ${f.keyNutrients}',
                                  allowFullscreen: true,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            f.displayName,
                                            style: const TextStyle(
                                              fontSize: 15.5,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 3,
                                          ),
                                          decoration: BoxDecoration(
                                            color: VitaTheme.fruitGreen
                                                .withValues(alpha: 0.14),
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Text(
                                            '${f.organs.length} organ${f.organs.length == 1 ? '' : 's'}',
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w700,
                                              color: VitaTheme.fruitGreen,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      f.keyNutrients,
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                        color: VitaTheme.fruitGreen,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      f.sampleBenefit,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        height: 1.4,
                                        color: scheme.onSurface
                                            .withValues(alpha: 0.84),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: f.organs.map((o) {
                              return ActionChip(
                                visualDensity: VisualDensity.compact,
                                avatar: Icon(
                                  o.system.icon,
                                  size: 14,
                                  color: o.system.color,
                                ),
                                label: Text(
                                  o.name,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                onPressed: () => _openOrganDetail(o),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              // TAB 2: Guided Exercises Library with Instant Timer
              Column(
                children: [
                  SizedBox(
                    height: 42,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: categories.map((cat) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(cat),
                            selected: _selectedExerciseCategory == cat,
                            onSelected: (_) => setState(
                              () => _selectedExerciseCategory = cat,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                      itemCount: visibleExercises.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final item = visibleExercises[index];
                        final ex = item.exercise;
                        return Card(
                          margin: EdgeInsets.zero,
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: VitaTheme.exerciseAmber
                                        .withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: const Icon(
                                    Icons.fitness_center_rounded,
                                    color: VitaTheme.exerciseAmber,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        ex.name,
                                        style: const TextStyle(
                                          fontSize: 14.5,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '${item.organ.name} • ${ex.category} • ${ex.formattedDuration}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: item.organ.system.color,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        ex.benefit,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.2,
                                          color: scheme.onSurface
                                              .withValues(alpha: 0.78),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                FilledButton.tonalIcon(
                                  style: FilledButton.styleFrom(
                                    backgroundColor: VitaTheme.exerciseAmber
                                        .withValues(alpha: 0.16),
                                    foregroundColor: VitaTheme.exerciseAmber,
                                  ),
                                  onPressed: () => ExerciseTimerDialog.show(
                                    context,
                                    exercise: ex,
                                    organName: item.organ.name,
                                    onCompleted: () =>
                                        widget.controller.markExerciseCompleted(
                                      organ: item.organ,
                                      exercise: ex,
                                    ),
                                  ),
                                  icon: const Icon(Icons.play_arrow_rounded,
                                      size: 18),
                                  label: const Text(
                                    'Start',
                                    style:
                                        TextStyle(fontWeight: FontWeight.w800),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),

              // TAB 3: Vital Emergency Red-Flag Reference
              ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                children: const [
                  _EmergencyCard(
                    title: 'Stroke — F.A.S.T. Emergency (Brain)',
                    icon: Icons.psychology_rounded,
                    details:
                        'Face drooping on one side, Arm weakness/numbness, Speech slurred or jumbled, Time to call emergency services immediately. Also sudden worst headache or vision loss.',
                  ),
                  SizedBox(height: 10),
                  _EmergencyCard(
                    title: 'Heart Attack — Male & Female Signs',
                    icon: Icons.favorite_rounded,
                    details:
                        'Chest pressure/squeezing lasting >5 min, pain spreading to arm, jaw, neck, or back, cold sweats, shortness of breath. Women frequently also report sudden severe fatigue, nausea, or upper-back/jaw pain without crushing chest pain.',
                  ),
                  SizedBox(height: 10),
                  _EmergencyCard(
                    title: 'Breathing & Pulmonary Embolism (Lungs)',
                    icon: Icons.air_rounded,
                    details:
                        'Sudden unexplained shortness of breath, sharp stabbing chest pain on inhale, bluish lips, coughing blood, or sudden one-sided swollen/painful calf.',
                  ),
                  SizedBox(height: 10),
                  _EmergencyCard(
                    title: 'Abdominal & Organ Emergencies',
                    icon: Icons.local_hospital_rounded,
                    details:
                        'Migrating sharp lower-right pain (appendicitis), vomiting blood or black tarry stools (GI bleed), severe flank pain with fever (obstructed infected kidney stone), or sudden severe rigid abdomen.',
                  ),
                  SizedBox(height: 10),
                  _EmergencyCard(
                    title: 'Sex-Specific Pelvic Emergencies',
                    icon: Icons.emergency_rounded,
                    details:
                        'Males: Sudden severe one-sided scrotal pain/swelling (testicular torsion — surgical emergency within 6 hrs) or sudden inability to urinate. Females: Positive pregnancy test with one-sided pelvic pain, dizziness, or shoulder-tip pain (ectopic pregnancy) or sudden agonizing ovarian torsion.',
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _EmergencyCard extends StatelessWidget {
  const _EmergencyCard({
    required this.title,
    required this.icon,
    required this.details,
  });

  final String title;
  final IconData icon;
  final String details;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: VitaTheme.alertRed.withValues(alpha: isDark ? 0.16 : 0.07),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: VitaTheme.alertRed.withValues(alpha: 0.34)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: VitaTheme.alertRed, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: isDark
                        ? const Color(0xFFFCA5A5)
                        : const Color(0xFF991B1B),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            details,
            style: TextStyle(
              fontSize: 13.2,
              height: 1.48,
              color:
                  Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.9),
            ),
          ),
        ],
      ),
    );
  }
}
