import 'package:assingment_ten_minutes/constant/app_api_url.dart';
import 'package:assingment_ten_minutes/features/notices/data/datasources/notice_mock_dio_adapter.dart';
import 'package:assingment_ten_minutes/features/notices/data/models/notice_dto.dart';
import 'package:assingment_ten_minutes/features/notices/data/models/notice_read_response_dto.dart';
import 'package:assingment_ten_minutes/features/notices/domain/entities/notice_entity.dart';
import 'package:assingment_ten_minutes/features/notices/domain/repositories/notice_repository.dart';
import 'package:assingment_ten_minutes/utils/app_log.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl._privateConstructor()
    : _mockAdapter = NoticeMockDioAdapter() {
    _dio = _createDio(_mockAdapter);
  }

  static final NoticeRepositoryImpl _instance =
      NoticeRepositoryImpl._privateConstructor();
  static NoticeRepositoryImpl get instance => _instance;

  final NoticeMockDioAdapter _mockAdapter;
  late final Dio _dio;
  final AppApiUrl _api = AppApiUrl.instance;

  @override
  bool get failNextLoadOnce => _mockAdapter.failNextLoadOnce;

  @override
  set failNextLoadOnce(bool value) => _mockAdapter.failNextLoadOnce = value;

  @override
  bool get failNextSaveOnce => _mockAdapter.failNextSaveOnce;

  @override
  set failNextSaveOnce(bool value) => _mockAdapter.failNextSaveOnce = value;

  @override
  Future<void> resetReadState() => _mockAdapter.resetReadState();

  /// GET /notices (or GET /notices?filter=unread) -> 200 with `{ server_time, notices }`
  @override
  Future<NoticeFeedEntity?> getNotices({String? filter}) async {
    try {
      final query = filter != null ? <String, dynamic>{'filter': filter} : null;
      final response = await _dio.get<dynamic>(
        _api.notices,
        queryParameters: query,
      );
      if (response.statusCode != 200) return null;
      final map = _extractMap(response.data);
      return map != null ? NoticeResponseDto.fromJson(map).toEntity() : null;
    } catch (e) {
      errorLog('getNotices repo', e);
      return null;
    }
  }

  @override
  Future<NoticeFeedEntity?> getAllNotices() => getNotices();

  @override
  Future<NoticeFeedEntity?> getUnreadNotices() => getNotices(filter: 'unread');

  /// POST /notices/{id}/read -> 200 with `{ id, is_read: true }`
  @override
  Future<NoticeReadResultEntity?> markNoticeRead(String id) async {
    try {
      final response = await _dio.post<dynamic>(_api.noticeRead(id));
      if (response.statusCode != 200) return null;
      final map = _extractMap(response.data);
      return map != null
          ? NoticeReadResponseDto.fromJson(map).toEntity()
          : null;
    } catch (e) {
      errorLog('markNoticeRead repo', e);
      return null;
    }
  }

  /// POST /notices/read-all -> 200 with `{ updated: count }`
  @override
  Future<NoticeReadAllResultEntity?> markAllNoticesRead() async {
    try {
      final response = await _dio.post<dynamic>(_api.noticesReadAll);
      if (response.statusCode != 200) return null;
      final map = _extractMap(response.data);
      return map != null
          ? NoticeReadAllResponseDto.fromJson(map).toEntity()
          : null;
    } catch (e) {
      errorLog('markAllNoticesRead repo', e);
      return null;
    }
  }

  Dio _createDio(NoticeMockDioAdapter adapter) {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://mock.local',
        responseType: ResponseType.json,
      ),
    );
    dio.httpClientAdapter = adapter;
    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: false,
          requestBody: false,
          responseBody: false,
        ),
      );
    }
    return dio;
  }

  Map<String, dynamic>? _extractMap(dynamic response) {
    if (response is! Map) return null;
    final payload = response['data'] is Map
        ? response['data'] as Map
        : response;
    return Map<String, dynamic>.from(payload);
  }
}
