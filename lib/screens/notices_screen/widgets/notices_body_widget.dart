import 'package:assingment_ten_minutes/screens/notices_screen/providers/notices_provider.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notice_filter_bar_widget.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notice_list_view_widget.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notices_header_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NoticesBodyWidget extends ConsumerWidget {
  const NoticesBodyWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showFilters = ref.watch(noticesProvider.select((s) => s.isLoading || (!s.hasError && s.notices.isNotEmpty)));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const NoticesHeaderWidget(),
        if (showFilters) ...const [SizedBox(height: 14), NoticeFilterBarWidget(), SizedBox(height: 18)],
        const Expanded(child: NoticeListViewWidget()),
      ],
    );
  }
}
