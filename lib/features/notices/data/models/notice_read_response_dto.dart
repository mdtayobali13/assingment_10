import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice_read_response_dto.freezed.dart';
part 'notice_read_response_dto.g.dart';

@freezed
abstract class NoticeReadResponseDto with _$NoticeReadResponseDto {
  const NoticeReadResponseDto._();

  const factory NoticeReadResponseDto({
    @Default('') String id,
    @JsonKey(name: 'is_read') @Default(false) bool isRead,
  }) = _NoticeReadResponseDto;

  factory NoticeReadResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeReadResponseDtoFromJson(json);

  NoticeReadResultEntity toEntity() =>
      NoticeReadResultEntity(id: id, isRead: isRead);
}

@freezed
abstract class NoticeReadAllResponseDto with _$NoticeReadAllResponseDto {
  const NoticeReadAllResponseDto._();

  const factory NoticeReadAllResponseDto({@Default(0) int updated}) =
      _NoticeReadAllResponseDto;

  factory NoticeReadAllResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeReadAllResponseDtoFromJson(json);

  NoticeReadAllResultEntity toEntity() =>
      NoticeReadAllResultEntity(updated: updated);
}
