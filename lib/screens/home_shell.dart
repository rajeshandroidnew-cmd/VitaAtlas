import 'package:material_ui/material_ui.dart';
import '../state/atlas_controller.dart';
import '../theme/vita_theme.dart';
import '../widgets/male_female_toggle.dart';
import 'body_map_screen.dart';
import 'my_health_screen.dart';
import 'organs_explorer_screen.dart';
import 'saved_settings_screen.dart';
import 'wellness_hub_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.controller});

  final AtlasController controller;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  static const _destinations = [
    (
      icon: Icons.accessibility_new_outlined,
      selectedIcon: Icons.accessibility_new_rounded,
      label: 'Body Map',
    ),
    (
      icon: Icons.grid_view_outlined,
      selectedIcon: Icons.grid_view_rounded,
      label: '35 Organs',
    ),
    (
      icon: Icons.monitor_heart_outlined,
      selectedIcon: Icons.monitor_heart_rounded,
      label: 'My Health',
    ),
    (
      icon: Icons.eco_outlined,
      selectedIcon: Icons.eco_rounded,
      label: 'Wellness',
    ),
    (
      icon: Icons.bookmarks_outlined,
      selectedIcon: Icons.bookmarks_rounded,
      label: 'Saved',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 900;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final body = IndexedStack(
          index: _selectedIndex,
          children: [
            BodyMapScreen(
              controller: widget.controller,
              isWideLayout: isWide,
            ),
            OrgansExplorerScreen(
              controller: widget.controller,
              isWideLayout: isWide,
            ),
            MyHealthScreen(controller: widget.controller),
            WellnessHubScreen(controller: widget.controller),
            SavedSettingsScreen(controller: widget.controller),
          ],
        );

        return Scaffold(
          appBar: AppBar(
            titleSpacing: 16,
            title: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF14A89C), Color(0xFF0A5E63)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.favorite_rounded,
                    color: Colors.white,
                    size: 19,
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'VitaAtlas',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.4,
                      ),
                    ),
                    if (isWide)
                      Text(
                        'Human Organ & Health Atlas • 35 ${widget.controller.activeSex.label} Organs',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withValues(alpha: 0.62),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            actions: [
              if (widget.controller.familyMembers.length > 1)
                PopupMenuButton<String>(
                  tooltip: 'Switch Family Profile',
                  onSelected: widget.controller.switchFamilyMember,
                  itemBuilder: (context) => widget.controller.familyMembers
                      .map(
                        (m) => PopupMenuItem<String>(
                          value: m.id,
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: m.avatarColor,
                                radius: 12,
                                child: Text(
                                  m.initials,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '${m.displayName} (${m.relation.label})',
                                  style: TextStyle(
                                    fontWeight:
                                        m.id == widget.controller.activeMember.id
                                            ? FontWeight.w800
                                            : FontWeight.w500,
                                  ),
                                ),
                              ),
                              Icon(m.sex.icon, size: 15),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: CircleAvatar(
                      radius: 15,
                      backgroundColor:
                          widget.controller.activeMember.avatarColor,
                      child: Text(
                        widget.controller.activeMember.initials,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ),
              MaleFemaleToggle(
                activeSex: widget.controller.activeSex,
                onChanged: widget.controller.setSex,
                compact: !isWide,
              ),
              const SizedBox(width: 4),
              IconButton(
                tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
                onPressed: widget.controller.toggleTheme,
                icon: Icon(
                  isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                ),
              ),
              const SizedBox(width: 6),
            ],
          ),
          body: isWide
              ? Row(
                  children: [
                    NavigationRail(
                      selectedIndex: _selectedIndex,
                      onDestinationSelected: (i) =>
                          setState(() => _selectedIndex = i),
                      labelType: NavigationRailLabelType.all,
                      backgroundColor: isDark
                          ? const Color(0xFF0E1A22)
                          : Colors.white,
                      indicatorColor:
                          VitaTheme.primaryTeal.withValues(alpha: 0.16),
                      destinations: _destinations
                          .map(
                            (d) => NavigationRailDestination(
                              icon: Icon(d.icon),
                              selectedIcon: Icon(
                                d.selectedIcon,
                                color: isDark
                                    ? VitaTheme.primaryTealDark
                                    : VitaTheme.primaryTeal,
                              ),
                              label: Text(d.label),
                            ),
                          )
                          .toList(),
                    ),
                    VerticalDivider(
                      width: 1,
                      color:
                          Theme.of(context).dividerColor.withValues(alpha: 0.2),
                    ),
                    Expanded(child: body),
                  ],
                )
              : body,
          bottomNavigationBar: isWide
              ? null
              : NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (i) =>
                      setState(() => _selectedIndex = i),
                  destinations: _destinations
                      .map(
                        (d) => NavigationDestination(
                          icon: Icon(d.icon),
                          selectedIcon: Icon(
                            d.selectedIcon,
                            color: isDark
                                ? VitaTheme.primaryTealDark
                                : VitaTheme.primaryTeal,
                          ),
                          label: d.label,
                        ),
                      )
                      .toList(),
                ),
        );
      },
    );
  }
}
