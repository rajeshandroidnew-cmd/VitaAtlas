import 'package:material_ui/material_ui.dart';
import '../data/image_catalog.dart';
import '../data/organs_repository.dart';
import '../state/atlas_controller.dart';
import '../theme/vita_theme.dart';
import '../widgets/male_female_toggle.dart';
import '../widgets/network_medical_image.dart';
import 'organ_detail_screen.dart';

class SavedSettingsScreen extends StatelessWidget {
  const SavedSettingsScreen({
    super.key,
    required this.controller,
  });

  final AtlasController controller;

  @override
  Widget build(BuildContext context) {
    final saved = controller.bookmarkedOrgans;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scheme = Theme.of(context).colorScheme;
    final activeOrgans = controller.activeOrgans;
    final totalDiseases =
        activeOrgans.fold<int>(0, (sum, o) => sum + o.diseases.length);
    final totalMeds =
        activeOrgans.fold<int>(0, (sum, o) => sum + o.medicines.length);
    final totalExercises =
        activeOrgans.fold<int>(0, (sum, o) => sum + o.exercises.length);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        // Stats summary card
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [const Color(0xFF0E3A3D), const Color(0xFF102432)]
                  : [const Color(0xFF0D7377), const Color(0xFF0F766E)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.health_and_safety_rounded,
                      color: Colors.white, size: 24),
                  SizedBox(width: 8),
                  Text(
                    'VitaAtlas Health Library',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${controller.activeSex.label} Mode Active • ${OrgansRepository.sharedCount()} Shared + ${OrgansRepository.maleOnlyCount()} Male / ${OrgansRepository.femaleOnlyCount()} Female Organ Profiles',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.85),
                  fontSize: 12.2,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  _StatPill(value: '${activeOrgans.length}', label: 'Organs'),
                  const SizedBox(width: 8),
                  _StatPill(value: '$totalDiseases', label: 'Conditions'),
                  const SizedBox(width: 8),
                  _StatPill(value: '$totalMeds', label: 'Med Classes'),
                  const SizedBox(width: 8),
                  _StatPill(value: '$totalExercises', label: 'Exercises'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Bookmarked organs
        Row(
          children: [
            const Icon(Icons.bookmark_rounded,
                size: 20, color: VitaTheme.primaryTeal),
            const SizedBox(width: 8),
            Text(
              'Saved Organs (${saved.length})',
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (saved.isEmpty)
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Tap the bookmark icon on any organ to pin it here for quick reference.',
                style: TextStyle(
                  color: scheme.onSurface.withValues(alpha: 0.68),
                ),
              ),
            ),
          )
        else
          ...saved.map((organ) {
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                leading: SizedBox(
                  width: 50,
                  height: 50,
                  child: NetworkMedicalImage(
                    url: ImageCatalog.organUrl(organ.id),
                    fallbackIcon: organ.system.icon,
                    accentColor: organ.system.color,
                    fit: BoxFit.contain,
                    backgroundColor: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                title: Text(
                  organ.name,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                subtitle: Text(
                  '${organ.system.label} • ${organ.diseases.length} diseases • ${organ.fruits.first.name}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: IconButton(
                  tooltip: 'Remove Bookmark',
                  onPressed: () => controller.toggleBookmark(organ.id),
                  icon: const Icon(
                    Icons.bookmark_remove_rounded,
                    color: VitaTheme.primaryTeal,
                  ),
                ),
                onTap: () {
                  controller.selectOrgan(organ.id);
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => OrganDetailScreen(
                        controller: controller,
                        organ: organ,
                      ),
                    ),
                  );
                },
              ),
            );
          }),

        const SizedBox(height: 18),

        // Preferences Card
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'App Preferences',
                  style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Anatomical Mode',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Updates silhouette, 35 organs & sex-specific insights',
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    MaleFemaleToggle(
                      activeSex: controller.activeSex,
                      onChanged: controller.setSex,
                      compact: true,
                    ),
                  ],
                ),
                const Divider(height: 24),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Dark Mode',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text(
                    'Comfortable low-glare reading for night study',
                    style: TextStyle(fontSize: 12),
                  ),
                  value: controller.themeMode == ThemeMode.dark,
                  onChanged: (_) => controller.toggleTheme(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),

        // Medical Disclaimer & Image Licensing Card
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.info_outline_rounded,
                        size: 19, color: VitaTheme.medicineIndigo),
                    SizedBox(width: 8),
                    Text(
                      'Medical Disclaimer & Sources',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'VitaAtlas is an educational human anatomy and wellness atlas built for Android and Windows. All disease summaries, nutritional guidance, exercise routines, and doctor-approved medication references are strictly for general education and DO NOT substitute for personalized medical diagnosis, emergency care, or prescriptions from a licensed physician.\n\nAnatomical diagrams and fruit photographs are loaded live over HTTPS from Wikimedia Commons (Blausen Medical Gallery CC-BY 3.0, OpenStax Anatomy & Physiology CC-BY 4.0, SEER Training Public Domain, and Creative Commons contributors).',
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.48,
                    color: scheme.onSurface.withValues(alpha: 0.78),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.86),
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
