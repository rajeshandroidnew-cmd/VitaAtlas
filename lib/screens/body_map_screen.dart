import 'package:material_ui/material_ui.dart';
import '../data/image_catalog.dart';
import '../models/organ_models.dart';
import '../state/atlas_controller.dart';
import '../theme/vita_theme.dart';
import '../widgets/interactive_body_map.dart';
import '../widgets/network_medical_image.dart';
import 'organ_detail_screen.dart';

class BodyMapScreen extends StatelessWidget {
  const BodyMapScreen({
    super.key,
    required this.controller,
    required this.isWideLayout,
  });

  final AtlasController controller;
  final bool isWideLayout;

  void _openOrgan(BuildContext context, OrganInfo organ) {
    controller.selectOrgan(organ.id);
    if (!isWideLayout) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => OrganDetailScreen(
            controller: controller,
            organ: organ,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final organs = controller.regionOrgans;
    final selected = controller.selectedOrgan;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sexAccent = VitaTheme.sexColor(controller.activeSex, dark: isDark);

    final mapColumn = Column(
      children: [
        // Body region filter chips
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text('All ${controller.activeOrgans.length}'),
                  selected: controller.selectedRegion == null,
                  onSelected: (_) => controller.setSelectedRegion(null),
                ),
              ),
              ...BodyRegion.values.map((region) {
                final count = controller.activeOrgans
                    .where((o) => o.region == region)
                    .length;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    avatar: Icon(region.icon, size: 16),
                    label: Text('${region.label} ($count)'),
                    selected: controller.selectedRegion == region,
                    onSelected: (_) => controller.setSelectedRegion(
                      controller.selectedRegion == region ? null : region,
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 8),

        // Interactive Silhouette Canvas
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: InteractiveBodyMap(
              sex: controller.activeSex,
              organs: organs,
              selectedOrgan: selected,
              selectedRegion: controller.selectedRegion,
              onSelectOrgan: (organ) => controller.selectOrgan(organ.id),
            ),
          ),
        ),
        const SizedBox(height: 8),

        // Quick-tap horizontal organ strip for active region
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: organs.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final organ = organs[index];
              final isSel = organ.id == selected.id;
              return ActionChip(
                backgroundColor: isSel
                    ? organ.system.color
                    : (isDark ? const Color(0xFF13222C) : Colors.white),
                side: BorderSide(
                  color: isSel
                      ? organ.system.color
                      : organ.system.color.withValues(alpha: 0.25),
                ),
                avatar: Icon(
                  organ.system.icon,
                  size: 15,
                  color: isSel ? Colors.white : organ.system.color,
                ),
                label: Text(
                  organ.name,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: isSel
                        ? Colors.white
                        : Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                onPressed: () => controller.selectOrgan(organ.id),
              );
            },
          ),
        ),

        // Compact selected organ preview card (for mobile / quick action)
        if (!isWideLayout)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () => _openOrgan(context, selected),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF121F27) : Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: selected.system.color.withValues(alpha: 0.35),
                    width: 1.4,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 62,
                      height: 62,
                      child: NetworkMedicalImage(
                        url: ImageCatalog.organUrl(selected.id),
                        fallbackIcon: selected.system.icon,
                        accentColor: selected.system.color,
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
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  selected.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              if (selected.visibility !=
                                  OrganVisibility.both) ...[
                                const SizedBox(width: 6),
                                Icon(
                                  controller.activeSex.icon,
                                  size: 15,
                                  color: sexAccent,
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            selected.subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withValues(alpha: 0.68),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '${selected.diseases.length} Diseases • ${selected.fruits.length} Fruits • ${selected.medicines.length} Meds • ${selected.exercises.length} Exercises',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: selected.system.color,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: selected.system.color,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => _openOrgan(context, selected),
                      child: const Text(
                        'Explore',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          const SizedBox(height: 12),
      ],
    );

    if (!isWideLayout) return mapColumn;

    // Desktop / Windows Master-Detail Split Layout
    return Row(
      children: [
        SizedBox(width: 470, child: mapColumn),
        VerticalDivider(
          width: 1,
          color: Theme.of(context).dividerColor.withValues(alpha: 0.25),
        ),
        Expanded(
          child: OrganDetailPanel(
            controller: controller,
            organ: selected,
          ),
        ),
      ],
    );
  }
}
