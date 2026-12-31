import 'package:material_ui/material_ui.dart';

import '../widgets/glass_container.dart';
import '../widgets/responsive_page.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  static const List<_ServiceItem> _services = [
    _ServiceItem(
      icon: Icons.badge_outlined,
      title: 'Identity & IDs',
      description: 'ID cards, certificates, and identity-related services.',
    ),
    _ServiceItem(
      icon: Icons.health_and_safety_outlined,
      title: 'Health & Welfare',
      description: 'Health schemes, benefits, and welfare support.',
    ),
    _ServiceItem(
      icon: Icons.school_outlined,
      title: 'Education',
      description: 'Scholarships, admissions, and education services.',
    ),
    _ServiceItem(
      icon: Icons.home_work_outlined,
      title: 'Housing & Utilities',
      description: 'Housing, utilities, and local civic services.',
    ),
    _ServiceItem(
      icon: Icons.work_outline,
      title: 'Jobs & Skills',
      description: 'Employment programs and skill development.',
    ),
    _ServiceItem(
      icon: Icons.account_balance_outlined,
      title: 'Taxes & Finance',
      description: 'Tax, payments, and financial assistance services.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final crossAxisCount = width >= 1024
        ? 3
        : width >= 600
            ? 2
            : 1;

    return ResponsivePage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Services',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Find government services by category.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          GlassContainer(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Search services (coming next prompt)',
                prefixIcon: Icon(Icons.search),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                filled: false,
              ),
            ),
          ),
          const SizedBox(height: 20),
          GridView.builder(
            itemCount: _services.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: 132,
            ),
            itemBuilder: (context, index) {
              final item = _services[index];
              return GlassContainer(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(item.icon, color: theme.colorScheme.primary),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.description,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ServiceItem {
  final IconData icon;
  final String title;
  final String description;

  const _ServiceItem({
    required this.icon,
    required this.title,
    required this.description,
  });
}

