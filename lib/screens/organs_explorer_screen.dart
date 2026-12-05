import 'package:material_ui/material_ui.dart';
import '../data/image_catalog.dart';
import '../models/organ_models.dart';
import '../state/atlas_controller.dart';
import '../theme/vita_theme.dart';
import '../widgets/network_medical_image.dart';
import 'organ_detail_screen.dart';

class OrgansExplorerScreen extends StatefulWidget {
  const OrgansExplorerScreen({
    super.key,
    required this.controller,
    required this.isWideLayout,
  });

  final AtlasController controller;
  final bool isWideLayout;

  @override
  State<OrgansExplorerScreen> createState() => _OrgansExplorerScreenState();
}

class _OrgansExplorerScreenState extends State<OrgansExplorerScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController =
        TextEditingController(text: widget.controller.searchQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openOrgan(OrganInfo organ) {
    widget.controller.selectOrgan(organ.id);
    if (!widget.isWideLayout) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => OrganDetailScreen(
            controller: widget.controller,
            organ: organ,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final filtered = controller.filteredOrgans;
    final activeAll = controller.activeOrgans;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sexColor = VitaTheme.sexColor(controller.activeSex, dark: isDark);

    final explorerPane = Column(
      children: [
        // Search Bar across organs, diseases, fruits, medicines & exercises
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 8),
          child: TextField(
            controller: _searchController,
            onChanged: controller.setSearchQuery,
            decoration: InputDecoration(
              hintText: 'Search 35 organs, diseases, fruits, meds, exercises…',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: controller.searchQuery.isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        _searchController.clear();
                        controller.setSearchQuery('');
                      },
                      icon: const Icon(Icons.clear_rounded),
                    )
                  : null,
            ),
          ),
        ),

        // Body System Filter Bar
        SizedBox(
          height: 42,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text('All (${activeAll.length})'),
                  selected: controller.selectedSystem == null,
                  onSelected: (_) => controller.setSelectedSystem(null),
                ),
              ),
              ...BodySystem.values.map((sys) {
                final count = activeAll.where((o) => o.system == sys).length;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    avatar: Icon(sys.icon, size: 16, color: sys.color),
                    label: Text('${sys.label} ($count)'),
                    selected: controller.selectedSystem == sys,
                    onSelected: (_) => controller.setSelectedSystem(
                      controller.selectedSystem == sys ? null : sys,
                    ),
                  ),
                );
              }),
            ],
          ),
        ),

        // Count summary strip
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 6),
          child: Row(
            children: [
              Icon(controller.activeSex.icon, size: 16, color: sexColor),
              const SizedBox(width: 6),
              Text(
                'Showing ${filtered.length} of ${activeAll.length} ${controller.activeSex.label} Organs',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: 0.72),
                ),
              ),
              const Spacer(),
              if (controller.selectedSystem != null ||
                  controller.searchQuery.isNotEmpty)
                TextButton(
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                  ),
                  onPressed: () {
                    _searchController.clear();
                    controller.setSearchQuery('');
                    controller.setSelectedSystem(null);
                  },
                  child: const Text('Reset filters'),
                ),
            ],
          ),
        ),

        // Organ List
        Expanded(
          child: filtered.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.search_off_rounded,
                        size: 46,
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: 0.35),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'No matching organs found',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Try searching "heart", "diabetes", "blueberry", or "kegel"',
                        style: TextStyle(
                          fontSize: 13,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withValues(alpha: 0.60),
                        ),
                      ),
                    ],
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final organ = filtered[index];
                    final number = activeAll.indexOf(organ) + 1;
                    final isSelected =
                        widget.isWideLayout &&
                        controller.selectedOrgan.id == organ.id;
                    final isSaved = controller.isBookmarked(organ.id);

                    return InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => _openOrgan(organ),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? organ.system.color
                                  .withValues(alpha: isDark ? 0.22 : 0.09)
                              : (isDark
                                  ? const Color(0xFF121F27)
                                  : Colors.white),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: isSelected
                                ? organ.system.color
                                : (isDark
                                    ? Colors.white.withValues(alpha: 0.08)
                                    : Colors.teal.withValues(alpha: 0.12)),
                            width: isSelected ? 1.8 : 1.0,
                          ),
                        ),
                        child: Row(
                          children: [
                            Stack(
                              children: [
                                SizedBox(
                                  width: 72,
                                  height: 72,
                                  child: NetworkMedicalImage(
                                    url: ImageCatalog.organUrl(organ.id),
                                    fallbackIcon: organ.system.icon,
                                    accentColor: organ.system.color,
                                    fit: BoxFit.contain,
                                    backgroundColor: Colors.white,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                Positioned(
                                  left: 4,
                                  top: 4,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 5,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color:
                                          Colors.black.withValues(alpha: 0.65),
                                      borderRadius: BorderRadius.circular(7),
                                    ),
                                    child: Text(
                                      '#${number.toString().padLeft(2, '0')}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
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
                                          organ.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 15.5,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                      if (organ.visibility !=
                                          OrganVisibility.both)
                                        Container(
                                          margin:
                                              const EdgeInsets.only(left: 6),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 6,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: sexColor
                                                .withValues(alpha: 0.14),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                controller.activeSex.icon,
                                                size: 12,
                                                color: sexColor,
                                              ),
                                              const SizedBox(width: 2),
                                              Text(
                                                controller.activeSex.label,
                                                style: TextStyle(
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w800,
                                                  color: sexColor,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    organ.subtitle,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12.2,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface
                                          .withValues(alpha: 0.68),
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  Wrap(
                                    spacing: 6,
                                    runSpacing: 4,
                                    children: [
                                      _MiniTag(
                                        label: organ.system.label,
                                        color: organ.system.color,
                                      ),
                                      _MiniTag(
                                        label:
                                            'Top fruit: ${organ.fruits.first.name}',
                                        color: VitaTheme.fruitGreen,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  tooltip: isSaved ? 'Saved' : 'Save',
                                  onPressed: () =>
                                      controller.toggleBookmark(organ.id),
                                  icon: Icon(
                                    isSaved
                                        ? Icons.bookmark_rounded
                                        : Icons.bookmark_border_rounded,
                                    size: 20,
                                    color:
                                        isSaved ? VitaTheme.primaryTeal : null,
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  size: 20,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withValues(alpha: 0.40),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );

    if (!widget.isWideLayout) return explorerPane;

    return Row(
      children: [
        SizedBox(width: 470, child: explorerPane),
        VerticalDivider(
          width: 1,
          color: Theme.of(context).dividerColor.withValues(alpha: 0.25),
        ),
        Expanded(
          child: OrganDetailPanel(
            controller: controller,
            organ: controller.selectedOrgan,
          ),
        ),
      ],
    );
  }
}

class _MiniTag extends StatelessWidget {
  const _MiniTag({required this.label, required this.color});
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
