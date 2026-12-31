import 'package:material_ui/material_ui.dart';

import '../core/language/language_scope.dart';
import '../utils/responsive.dart';
import '../widgets/gapora_logo.dart';
import 'checklist_screen.dart';
import 'gap_checker_screen.dart';
import 'help_screen.dart';
import 'home_screen.dart';
import 'services_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;
  String _servicesQuery = '';

  void _onSelect(int index) {
    setState(() => _selectedIndex = index);
  }

  void _openTab(int index, {String? servicesQuery}) {
    setState(() {
      _selectedIndex = index;
      if (servicesQuery != null) {
        _servicesQuery = servicesQuery;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final useRail = !Responsive.isCompact(context);
    final theme = Theme.of(context);
    final lang = LanguageScope.watch(context);

    final items = [
      _NavItem(label: lang.t('home'), icon: Icons.home_outlined, selectedIcon: Icons.home_rounded),
      _NavItem(label: lang.t('services'), icon: Icons.grid_view_outlined, selectedIcon: Icons.grid_view_rounded),
      _NavItem(label: lang.t('gap_check'), icon: Icons.fact_check_outlined, selectedIcon: Icons.fact_check_rounded),
      _NavItem(label: lang.t('checklist'), icon: Icons.checklist_outlined, selectedIcon: Icons.checklist_rounded),
      _NavItem(label: lang.t('help'), icon: Icons.support_agent_outlined, selectedIcon: Icons.support_agent),
    ];

    final pages = <Widget>[
      HomeScreen(onOpenTab: _openTab),
      ServicesScreen(
        key: ValueKey('services-'),
        initialQuery: _servicesQuery,
      ),
      GapCheckerScreen(onOpenTab: (i) => _openTab(i)),
      const ChecklistScreen(),
      const HelpScreen(),
    ];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              theme.colorScheme.primary.withValues(alpha: 0.10),
              theme.colorScheme.surface,
              theme.colorScheme.secondary.withValues(alpha: 0.08),
            ],
          ),
        ),
        child: SafeArea(
          child: Row(
            children: [
              if (useRail)
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _onSelect,
                  labelType: Responsive.isExpanded(context)
                      ? NavigationRailLabelType.none
                      : NavigationRailLabelType.all,
                  extended: Responsive.isExpanded(context),
                  leading: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: GaporaLogo(size: 44),
                  ),
                  destinations: [
                    for (final item in items)
                      NavigationRailDestination(
                        icon: Icon(item.icon),
                        selectedIcon: Icon(item.selectedIcon),
                        label: Text(item.label),
                      ),
                  ],
                ),
              if (useRail)
                VerticalDivider(
                  width: 1,
                  thickness: 1,
                  color: theme.colorScheme.outline.withValues(alpha: 0.12),
                ),
              Expanded(
                child: IndexedStack(
                  index: _selectedIndex,
                  children: pages,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: useRail
          ? null
          : Container(
              decoration: BoxDecoration(
                color: theme.colorScheme.surface.withValues(alpha: 0.96),
                border: Border(
                  top: BorderSide(
                    color: theme.colorScheme.primary.withValues(alpha: 0.10),
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.primary.withValues(alpha: 0.08),
                    blurRadius: 20,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: NavigationBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                selectedIndex: _selectedIndex,
                onDestinationSelected: _onSelect,
                destinations: [
                  for (final item in items)
                    NavigationDestination(
                      icon: Icon(item.icon),
                      selectedIcon: Icon(item.selectedIcon),
                      label: item.label,
                    ),
                ],
              ),
            ),
    );
  }
}

class _NavItem {
  final String label;
  final IconData icon;
  final IconData selectedIcon;

  const _NavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });
}
