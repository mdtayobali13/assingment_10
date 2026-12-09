enum NoticeFilter {
  all(translationKey: 'notices.filters.all'),
  unread(translationKey: 'notices.filters.unread', queryValue: 'unread'),
  exams(translationKey: 'notices.filters.exams'),
  classes(translationKey: 'notices.filters.classes');

  const NoticeFilter({required this.translationKey, this.queryValue});

  final String translationKey;
  final String? queryValue;
}
