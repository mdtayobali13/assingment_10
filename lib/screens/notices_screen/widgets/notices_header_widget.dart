import 'package:assingment_ten_minutes/screens/notices_screen/providers/notices_provider.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/mark_all_read_button_widget.dart';
import 'package:assingment_ten_minutes/screens/notices_screen/widgets/notices_title_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NoticesHeaderWidget extends ConsumerWidget {
  const NoticesHeaderWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showAction = ref.watch(noticesProvider.select((s) => !s.isLoading && !s.hasError && s.notices.isNotEmpty));
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 24, 18, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [const NoticesTitleWidget(), if (showAction) const MarkAllReadButtonWidget()],
      ),
    );
  }
}
