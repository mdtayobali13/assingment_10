// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoticeResponseDto _$NoticeResponseDtoFromJson(Map<String, dynamic> json) =>
    _NoticeResponseDto(
      serverTime: json['server_time'] as String? ?? '',
      notices:
          (json['notices'] as List<dynamic>?)
              ?.map((e) => NoticeDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <NoticeDto>[],
    );

Map<String, dynamic> _$NoticeResponseDtoToJson(_NoticeResponseDto instance) =>
    <String, dynamic>{
      'server_time': instance.serverTime,
      'notices': instance.notices,
    };

_NoticeDto _$NoticeDtoFromJson(Map<String, dynamic> json) => _NoticeDto(
  id: json['id'] as String? ?? '',
  category: json['category'] as String? ?? 'general',
  titleEn: json['title_en'] as String? ?? '',
  titleBn: json['title_bn'] as String? ?? '',
  bodyEn: json['body_en'] as String? ?? '',
  bodyBn: json['body_bn'] as String? ?? '',
  publishedAt: json['published_at'] as String? ?? '',
  isRead: json['is_read'] as bool? ?? false,
);

Map<String, dynamic> _$NoticeDtoToJson(_NoticeDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
      'title_en': instance.titleEn,
      'title_bn': instance.titleBn,
      'body_en': instance.bodyEn,
      'body_bn': instance.bodyBn,
      'published_at': instance.publishedAt,
      'is_read': instance.isRead,
    };
