enum NoticeCategory {
  exams(key: 'exams', translationKey: 'notices.categories.exams'),
  classes(key: 'classes', translationKey: 'notices.categories.classes'),
  general(key: 'general', translationKey: 'notices.categories.general');

  const NoticeCategory({required this.key, required this.translationKey});

  final String key;
  final String translationKey;

  static NoticeCategory fromKey(String? value) {
    final normalized = value?.trim().toLowerCase();
    return NoticeCategory.values.firstWhere(
      (item) => item.key == normalized,
      orElse: () => NoticeCategory.general,
    );
  }
}
