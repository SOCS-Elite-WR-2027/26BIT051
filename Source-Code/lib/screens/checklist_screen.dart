import 'package:material_ui/material_ui.dart';

import '../models/checklist_item.dart';
import '../services/checklist_storage.dart';
import '../widgets/glass_container.dart';
import '../widgets/responsive_page.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  final ChecklistStorage _storage = ChecklistStorage();
  List<ChecklistItem> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await _storage.load();
    if (!mounted) return;
    setState(() {
      _items = items;
      _loading = false;
    });
  }

  Future<void> _save() async {
    await _storage.save(_items);
  }

  Future<void> _toggleItem(ChecklistItem item, bool? value) async {
    setState(() {
      _items = _items
          .map((e) => e.id == item.id ? e.copyWith(done: value ?? false) : e)
          .toList();
    });
    await _save();
  }

  Future<void> _deleteItem(ChecklistItem item) async {
    setState(() {
      _items = _items.where((e) => e.id != item.id).toList();
    });
    await _save();
  }

  Future<void> _addItem() async {
    final titleController = TextEditingController();
    final noteController = TextEditingController();
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add document'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Document name',
                  hintText: 'e.g. Voter ID',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: noteController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Note (optional)',
                  hintText: 'Why you need it',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Add'),
            ),
          ],
        );
      },
    );

    if (result != true) return;
    final title = titleController.text.trim();
    if (title.isEmpty) return;
    final note = noteController.text.trim();
    final item = ChecklistItem(
      id: 'custom-',
      title: title,
      subtitle: note.isEmpty ? 'Custom document' : note,
      isCustom: true,
    );
    setState(() {
      _items = [..._items, item];
    });
    await _save();
  }

  Future<void> _resetDefaults() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset checklist?'),
        content: const Text('This will restore the default document list and remove custom items.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Reset')),
        ],
      ),
    );
    if (confirm != true) return;
    setState(() {
      _items = List<ChecklistItem>.from(ChecklistStorage.defaults);
    });
    await _save();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final doneCount = _items.where((e) => e.done).length;
    final total = _items.length;
    final progress = total == 0 ? 0.0 : doneCount / total;

    return ResponsivePage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Checklist',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Reset to defaults',
                onPressed: _loading ? null : _resetDefaults,
                icon: const Icon(Icons.restart_alt_rounded),
              ),
            ],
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
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.task_alt_rounded, color: theme.colorScheme.primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '$doneCount of $total documents ready',
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                    Text('${(progress * 100).round()}%',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w700,
                        )),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.10),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (_loading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(child: CircularProgressIndicator()),
            )
          else ...[
            for (final item in _items) ...[
              GlassContainer(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Row(
                  children: [
                    Expanded(
                      child: CheckboxListTile(
                        value: item.done,
                        onChanged: (v) => _toggleItem(item, v),
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Text(
                          item.title,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            decoration: item.done ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        subtitle: Text(item.subtitle),
                        secondary: Icon(
                          item.done ? Icons.verified_rounded : Icons.description_outlined,
                          color: item.done ? theme.colorScheme.secondary : theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    if (item.isCustom)
                      IconButton(
                        tooltip: 'Remove',
                        onPressed: () => _deleteItem(item),
                        icon: Icon(Icons.delete_outline, color: theme.colorScheme.error),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 4),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _addItem,
                icon: const Icon(Icons.add),
                label: const Text('Add document'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
