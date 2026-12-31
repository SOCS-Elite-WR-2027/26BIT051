import 'package:material_ui/material_ui.dart';

import '../widgets/glass_container.dart';
import '../widgets/responsive_page.dart';

class ChecklistScreen extends StatelessWidget {
  const ChecklistScreen({super.key});

  static const List<_ChecklistItem> _items = [
    _ChecklistItem(title: 'Government ID proof', subtitle: 'Keep a valid ID ready'),
    _ChecklistItem(title: 'Address proof', subtitle: 'Utility bill or rental agreement'),
    _ChecklistItem(title: 'Income certificate', subtitle: 'If required for the service'),
    _ChecklistItem(title: 'Passport-size photo', subtitle: 'Recent photograph'),
    _ChecklistItem(title: 'Supporting documents', subtitle: 'Any service-specific records'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ResponsivePage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Checklist',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Manage the documents you need for government services.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          GlassContainer(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: theme.colorScheme.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'This is a starter checklist. Interactive tracking will be added in a next prompt.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final item in _items) ...[
            GlassContainer(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: CheckboxListTile(
                value: false,
                onChanged: (_) {},
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(
                  item.title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(item.subtitle),
                secondary: Icon(
                  Icons.description_outlined,
                  color: theme.colorScheme.secondary,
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

class _ChecklistItem {
  final String title;
  final String subtitle;

  const _ChecklistItem({required this.title, required this.subtitle});
}

