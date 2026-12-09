// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_read_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoticeReadResponseDto _$NoticeReadResponseDtoFromJson(
  Map<String, dynamic> json,
) => _NoticeReadResponseDto(
  id: json['id'] as String? ?? '',
  isRead: json['is_read'] as bool? ?? false,
);

Map<String, dynamic> _$NoticeReadResponseDtoToJson(
  _NoticeReadResponseDto instance,
) => <String, dynamic>{'id': instance.id, 'is_read': instance.isRead};

_NoticeReadAllResponseDto _$NoticeReadAllResponseDtoFromJson(
  Map<String, dynamic> json,
) =>
    _NoticeReadAllResponseDto(updated: (json['updated'] as num?)?.toInt() ?? 0);

Map<String, dynamic> _$NoticeReadAllResponseDtoToJson(
  _NoticeReadAllResponseDto instance,
) => <String, dynamic>{'updated': instance.updated};
