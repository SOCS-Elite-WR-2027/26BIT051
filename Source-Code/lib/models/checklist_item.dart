class ChecklistItem {
  final String id;
  final String title;
  final String subtitle;
  final bool done;
  final bool isCustom;

  const ChecklistItem({
    required this.id,
    required this.title,
    required this.subtitle,
    this.done = false,
    this.isCustom = false,
  });

  ChecklistItem copyWith({
    String? id,
    String? title,
    String? subtitle,
    bool? done,
    bool? isCustom,
  }) {
    return ChecklistItem(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      done: done ?? this.done,
      isCustom: isCustom ?? this.isCustom,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'subtitle': subtitle,
        'done': done,
        'isCustom': isCustom,
      };

  factory ChecklistItem.fromMap(Map<String, dynamic> map) {
    return ChecklistItem(
      id: map['id'] as String? ?? '',
      title: map['title'] as String? ?? '',
      subtitle: map['subtitle'] as String? ?? '',
      done: map['done'] as bool? ?? false,
      isCustom: map['isCustom'] as bool? ?? false,
    );
  }
}
