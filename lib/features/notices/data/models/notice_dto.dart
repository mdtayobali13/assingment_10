import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_category.dart';
import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

@freezed
abstract class NoticeResponseDto with _$NoticeResponseDto {
  const NoticeResponseDto._();

  const factory NoticeResponseDto({
    @JsonKey(name: 'server_time') @Default('') String serverTime,
    @Default(<NoticeDto>[]) List<NoticeDto> notices,
  }) = _NoticeResponseDto;

  factory NoticeResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeResponseDtoFromJson(json);

  NoticeFeedEntity toEntity() {
    return NoticeFeedEntity(
      serverTime: serverTime,
      notices: notices.map((dto) => dto.toEntity()).toList(growable: false),
    );
  }
}

@freezed
abstract class NoticeDto with _$NoticeDto {
  const NoticeDto._();

  const factory NoticeDto({
    @Default('') String id,
    @Default('general') String category,
    @JsonKey(name: 'title_en') @Default('') String titleEn,
    @JsonKey(name: 'title_bn') @Default('') String titleBn,
    @JsonKey(name: 'body_en') @Default('') String bodyEn,
    @JsonKey(name: 'body_bn') @Default('') String bodyBn,
    @JsonKey(name: 'published_at') @Default('') String publishedAt,
    @JsonKey(name: 'is_read') @Default(false) bool isRead,
  }) = _NoticeDto;

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  NoticeEntity toEntity() {
    return NoticeEntity(
      id: id,
      category: NoticeCategory.fromKey(category),
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      publishedAt: publishedAt,
      isRead: isRead,
    );
  }
}
