enum NoticeFilter {
  all(label: 'All'),
  unread(label: 'Unread'),
  exams(label: 'Exams'),
  classes(label: 'Classes');

  const NoticeFilter({required this.label});

  final String label;
}
