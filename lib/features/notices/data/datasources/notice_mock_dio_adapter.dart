import 'dart:convert';

import 'package:assingment_ten_minutes/services/storage/storage_key.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NoticeMockDioAdapter implements HttpClientAdapter {
  NoticeMockDioAdapter({
    this.loadDelay = const Duration(seconds: 5),
    this.saveDelay = const Duration(milliseconds: 500),
    this.checkConnectivity = true,
  });

  final Duration loadDelay;
  final Duration saveDelay;
  final bool checkConnectivity;

  bool failNextLoadOnce = false;
  bool failNextSaveOnce = false;

  List<Map<String, dynamic>>? _memoryNotices;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.path;
    final method = options.method.toUpperCase();
    if (method == 'GET' && path == '/notices') {
      return _handleGetNotices(options);
    }
    if (method == 'POST' && path == '/notices/read-all') {
      return _handleReadAll();
    }
    if (method == 'POST' &&
        path.startsWith('/notices/') &&
        path.endsWith('/read')) {
      return _handleReadSingle(path);
    }
    return _jsonResponse({'message': 'Not found'}, 404);
  }

  Future<ResponseBody> _handleGetNotices(RequestOptions options) async {
    await Future<void>.delayed(loadDelay);
    if (await _shouldFailLoad()) {
      return _jsonResponse({'message': 'Network error'}, 503);
    }
    final notices = await _ensureLoaded();
    final filter = options.queryParameters['filter']?.toString();
    final filtered = filter == 'unread'
        ? notices.where((item) => item['is_read'] != true).toList()
        : notices;
    return _jsonResponse({
      'server_time': DateTime.now().toIso8601String(),
      // Comment out the line below (and use `const []`) to verify the Empty State:
      'notices': filtered.map((e) => Map<String, dynamic>.from(e)).toList(),
    }, 200);
  }

  Future<ResponseBody> _handleReadSingle(String path) async {
    await Future<void>.delayed(saveDelay);
    if (await _shouldFailSave()) {
      return _jsonResponse({'message': 'Save failed'}, 500);
    }
    final segments = path.split('/');
    final id = segments.length >= 3 ? segments[2] : '';
    final notices = await _ensureLoaded();
    for (final item in notices) {
      if (item['id'] == id) item['is_read'] = true;
    }
    await _persistReadIds(notices);
    return _jsonResponse({'id': id, 'is_read': true}, 200);
  }

  Future<ResponseBody> _handleReadAll() async {
    await Future<void>.delayed(saveDelay);
    if (await _shouldFailSave()) {
      return _jsonResponse({'message': 'Save failed'}, 500);
    }
    final notices = await _ensureLoaded();
    var updated = 0;
    for (final item in notices) {
      if (item['is_read'] != true) {
        item['is_read'] = true;
        updated++;
      }
    }
    await _persistReadIds(notices);
    return _jsonResponse({'updated': updated}, 200);
  }

  Future<void> resetReadState() async {
    _memoryNotices = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(StorageKey.instance.noticeReadIds);
  }

  Future<bool> _shouldFailLoad() async {
    if (failNextLoadOnce) {
      failNextLoadOnce = false;
      return true;
    }
    return _isOffline();
  }

  Future<bool> _shouldFailSave() async {
    if (failNextSaveOnce) {
      failNextSaveOnce = false;
      return true;
    }
    return _isOffline();
  }

  Future<bool> _isOffline() async {
    if (!checkConnectivity) return false;
    try {
      final results = await Connectivity().checkConnectivity();
      return results.isEmpty ||
          results.every((r) => r == ConnectivityResult.none);
    } catch (_) {
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> _ensureLoaded() async {
    if (_memoryNotices != null) return _memoryNotices!;
    final raw = await rootBundle.loadString('assets/mock/notices.json');
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final rawList = (decoded['notices'] as List<dynamic>? ?? const <dynamic>[]);
    final savedReadIds = await _loadSavedReadIds();
    _memoryNotices = rawList.whereType<Map<String, dynamic>>().map((item) {
      final copy = Map<String, dynamic>.from(item);
      if (savedReadIds.contains(copy['id'])) copy['is_read'] = true;
      return copy;
    }).toList();
    return _memoryNotices!;
  }

  Future<Set<String>> _loadSavedReadIds() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(StorageKey.instance.noticeReadIds) ??
            const <String>[])
        .toSet();
  }

  Future<void> _persistReadIds(List<Map<String, dynamic>> notices) async {
    final prefs = await SharedPreferences.getInstance();
    final readIds = notices
        .where((item) => item['is_read'] == true)
        .map((item) => item['id'].toString())
        .toList(growable: false);
    await prefs.setStringList(StorageKey.instance.noticeReadIds, readIds);
  }

  ResponseBody _jsonResponse(Map<String, dynamic> body, int statusCode) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
