import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_entity.dart';

abstract interface class NoticeRepository {
  bool get failNextLoadOnce;
  set failNextLoadOnce(bool value);

  bool get failNextSaveOnce;
  set failNextSaveOnce(bool value);

  Future<NoticeFeedEntity?> getNotices({String? filter});
  Future<NoticeFeedEntity?> getAllNotices();
  Future<NoticeFeedEntity?> getUnreadNotices();
  Future<NoticeReadResultEntity?> markNoticeRead(String id);
  Future<NoticeReadAllResultEntity?> markAllNoticesRead();
  Future<void> resetReadState();
}
