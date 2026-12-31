import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/checklist_item.dart';

class ChecklistStorage {
  static const String _key = 'gapora_checklist_v1';

  static const List<ChecklistItem> defaults = [
    ChecklistItem(
      id: 'id-proof',
      title: 'Government ID proof',
      subtitle: 'Aadhaar, voter ID, or other valid ID',
    ),
    ChecklistItem(
      id: 'address-proof',
      title: 'Address proof',
      subtitle: 'Utility bill, rental agreement, or ration card',
    ),
    ChecklistItem(
      id: 'income-cert',
      title: 'Income certificate',
      subtitle: 'Needed for many welfare schemes',
    ),
    ChecklistItem(
      id: 'photo',
      title: 'Passport-size photo',
      subtitle: 'Recent photograph for applications',
    ),
    ChecklistItem(
      id: 'bank',
      title: 'Bank account details',
      subtitle: 'Passbook or cancelled cheque copy',
    ),
  ];

  Future<List<ChecklistItem>> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key);
      if (raw == null || raw.isEmpty) {
        return List<ChecklistItem>.from(defaults);
      }
      final decoded = jsonDecode(raw) as List<dynamic>;
      final items = decoded
          .whereType<Map>()
          .map((e) => ChecklistItem.fromMap(Map<String, dynamic>.from(e)))
          .where((e) => e.id.isNotEmpty && e.title.isNotEmpty)
          .toList();
      if (items.isEmpty) return List<ChecklistItem>.from(defaults);
      return items;
    } catch (_) {
      return List<ChecklistItem>.from(defaults);
    }
  }

  Future<void> save(List<ChecklistItem> items) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = jsonEncode(items.map((e) => e.toMap()).toList());
      await prefs.setString(_key, raw);
    } catch (_) {
      // Ignore persistence errors; in-memory state still works.
    }
  }
}
