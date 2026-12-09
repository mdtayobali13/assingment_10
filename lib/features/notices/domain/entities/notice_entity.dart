import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_category.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice_entity.freezed.dart';

@freezed
abstract class NoticeFeedEntity with _$NoticeFeedEntity {
  const factory NoticeFeedEntity({
    required String serverTime,
    required List<NoticeEntity> notices,
  }) = _NoticeFeedEntity;
}

@freezed
abstract class NoticeEntity with _$NoticeEntity {
  const NoticeEntity._();

  const factory NoticeEntity({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
  }) = _NoticeEntity;

  bool get isUnread => !isRead;

  String titleForLocale(String languageCode) =>
      languageCode.startsWith('bn') ? titleBn : titleEn;

  String bodyForLocale(String languageCode) =>
      languageCode.startsWith('bn') ? bodyBn : bodyEn;

  String get formattedPublishedAt => _formatTime(publishedAt);

  static String _formatTime(String rawTime) {
    final parts = rawTime.split(':');
    if (parts.length < 2) return rawTime;
    final hour24 = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour24 == null || minute == null) return rawTime;
    final period = hour24 >= 12 ? 'PM' : 'AM';
    final hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
    return '$hour12:${minute.toString().padLeft(2, '0')} $period';
  }
}

@freezed
abstract class NoticeReadResultEntity with _$NoticeReadResultEntity {
  const factory NoticeReadResultEntity({
    required String id,
    required bool isRead,
  }) = _NoticeReadResultEntity;
}

@freezed
abstract class NoticeReadAllResultEntity with _$NoticeReadAllResultEntity {
  const factory NoticeReadAllResultEntity({required int updated}) =
      _NoticeReadAllResultEntity;
}
