import 'package:material_ui/material_ui.dart';

import '../core/language/app_language.dart';
import '../core/language/language_scope.dart';
import '../models/service_item.dart';
import '../utils/responsive.dart';
import '../widgets/gapora_logo.dart';
import '../widgets/glass_container.dart';
import '../widgets/responsive_page.dart';

class HomeScreen extends StatefulWidget {
  final void Function(int index, {String? servicesQuery})? onOpenTab;

  const HomeScreen({super.key, this.onOpenTab});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openServices([String? query]) {
    widget.onOpenTab?.call(1, servicesQuery: query ?? _searchController.text);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lang = LanguageScope.watch(context);
    final width = MediaQuery.sizeOf(context).width;
    final crossAxisCount = width >= 1100
        ? 4
        : width >= 700
            ? 2
            : 2;
    final popular = ServiceCatalog.all.take(4).toList();

    return ResponsivePage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(child: GaporaLogo(size: 52, showWordmark: true)),
              _LanguageToggle(
                isTamil: lang.isTamil,
                onChanged: (isTamil) => lang.setLanguage(isTamil ? AppLanguage.ta : AppLanguage.en),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            lang.t('welcome_dashboard'),
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            lang.t('welcome_subtitle'),
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          GlassContainer(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onSubmitted: (value) => _openServices(value),
              decoration: InputDecoration(
                hintText: lang.t('search_services_hint'),
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  tooltip: lang.t('search'),
                  onPressed: () => _openServices(),
                  icon: const Icon(Icons.arrow_forward_rounded),
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
              ),
            ),
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 900;
              final hero = _DashboardHero(onExplore: () => _openServices(''));
              final stats = _DashboardStats(lang: lang);
              if (wide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: hero),
                    const SizedBox(width: 12),
                    Expanded(flex: 2, child: stats),
                  ],
                );
              }
              return Column(
                children: [
                  hero,
                  const SizedBox(height: 12),
                  stats,
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          _SectionHeader(
            title: lang.t('service_shortcuts'),
            actionLabel: lang.t('see_all'),
            onAction: () => _openServices(''),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            itemCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: 152,
            ),
            itemBuilder: (context, index) {
              final items = [
                _ShortcutCard(
                  icon: Icons.grid_view_rounded,
                  title: lang.t('find_services'),
                  subtitle: lang.t('browse_all_services'),
                  color: theme.colorScheme.primary,
                  onTap: () => _openServices(''),
                ),
                _ShortcutCard(
                  icon: Icons.fact_check_rounded,
                  title: lang.t('gap_checker'),
                  subtitle: lang.t('check_what_you_need'),
                  color: theme.colorScheme.secondary,
                  onTap: () => widget.onOpenTab?.call(2),
                ),
                _ShortcutCard(
                  icon: Icons.checklist_rounded,
                  title: lang.t('checklist'),
                  subtitle: lang.t('track_documents'),
                  color: const Color(0xFF2E9C8F),
                  onTap: () => widget.onOpenTab?.call(3),
                ),
                _ShortcutCard(
                  icon: Icons.support_agent,
                  title: lang.t('get_help'),
                  subtitle: lang.t('support_faqs'),
                  color: const Color(0xFF3A8FB7),
                  onTap: () => widget.onOpenTab?.call(4),
                ),
              ];
              return items[index];
            },
          ),
          const SizedBox(height: 24),
          _SectionHeader(
            title: lang.t('popular_services'),
            actionLabel: lang.t('search'),
            onAction: () => _openServices(''),
          ),
          const SizedBox(height: 12),
          for (final service in popular) ...[
            GlassContainer(
              padding: const EdgeInsets.all(14),
              child: InkWell(
                onTap: () => _openServices(service.title),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(service.icon, color: theme.colorScheme.primary),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            service.title,
                            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            service.category,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right, color: theme.colorScheme.onSurfaceVariant),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _LanguageToggle extends StatelessWidget {
  final bool isTamil;
  final ValueChanged<bool> onChanged;
  const _LanguageToggle({required this.isTamil, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GlassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      borderRadius: BorderRadius.circular(999),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _LangChip(label: 'EN', selected: !isTamil, onTap: () => onChanged(false), theme: theme),
          _LangChip(label: 'தமிழ்', selected: isTamil, onTap: () => onChanged(true), theme: theme),
        ],
      ),
    );
  }
}

class _LangChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final ThemeData theme;
  const _LangChip({required this.label, required this.selected, required this.onTap, required this.theme});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? theme.colorScheme.primary.withValues(alpha: 0.14) : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: selected ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _DashboardHero extends StatelessWidget {
  final VoidCallback onExplore;
  const _DashboardHero({required this.onExplore});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lang = LanguageScope.watch(context);
    final isCompact = Responsive.isCompact(context);
    return GlassContainer(
      padding: EdgeInsets.all(isCompact ? 20 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              lang.t('citizen_assist'),
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            lang.t('your_services_simplified'),
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            lang.t('hero_body'),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: onExplore,
            icon: const Icon(Icons.search),
            label: Text(lang.t('search_services')),
          ),
        ],
      ),
    );
  }
}

class _DashboardStats extends StatelessWidget {
  final dynamic lang;
  const _DashboardStats({required this.lang});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _StatCard(icon: Icons.grid_view_rounded, label: lang.t('services_available'), value: '12+'),
        const SizedBox(height: 12),
        _StatCard(icon: Icons.check_circle_outline, label: lang.t('checklist_items'), value: '5'),
        const SizedBox(height: 12),
        _StatCard(icon: Icons.verified_user_outlined, label: lang.t('guided_support'), value: '24/7'),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _StatCard({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GlassContainer(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: theme.colorScheme.secondary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: theme.colorScheme.secondary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(label, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ),
          Text(value, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800, color: theme.colorScheme.primary)),
        ],
      ),
    );
  }
}

class _ShortcutCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _ShortcutCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GlassContainer(
      padding: const EdgeInsets.all(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 8),
            Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700), maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 4),
            Flexible(
              child: Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String actionLabel;
  final VoidCallback onAction;
  const _SectionHeader({required this.title, required this.actionLabel, required this.onAction});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(child: Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700))),
        TextButton(onPressed: onAction, child: Text(actionLabel)),
      ],
    );
  }
}
