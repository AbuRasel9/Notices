import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/failures.dart';
import '../models/notice_model.dart';

typedef RawNoticesJsonLoader = Future<String> Function();
typedef ReadOverridesReader = Map<String, bool> Function();
typedef DelayProvider = Duration Function();
typedef OneShotFlagConsumer = bool Function();

/// Configuration callbacks passed to [NoticeMockHttpAdapter] so tests and the
/// developer panel can control delays and one-shot failures deterministically.
class NoticeMockApiHooks {
  const NoticeMockApiHooks({
    required this.consumeFailNextLoad,
    required this.consumeFailNextSave,
    required this.consumeEmptyNextLoad,
    required this.getLoadDelay,
    this.getSaveDelay,
  });

  final OneShotFlagConsumer consumeFailNextLoad;
  final OneShotFlagConsumer consumeFailNextSave;
  final OneShotFlagConsumer consumeEmptyNextLoad;
  final DelayProvider getLoadDelay;
  final DelayProvider? getSaveDelay;
}

/// Custom Dio [HttpClientAdapter] that serves all mock Notice 101 endpoints
/// entirely in-memory without touching any external network:
///
/// - `GET /notices` -> `200` with `{ server_time, notices: [...] }`
/// - `GET /notices?filter=unread` -> `200` with unread notices only
/// - `POST /notices/{id}/read` -> `200` with `{ id, is_read: true }`
/// - `POST /notices/{id}/unread` -> `200` with `{ id, is_read: false }`
/// - `POST /notices/read-all` -> `200` with `{ updated: <count> }`
class NoticeMockHttpAdapter implements HttpClientAdapter {
  NoticeMockHttpAdapter({
    required this._loadRawJson,
    required this._readPersistedOverrides,
    required this._hooks,
  });

  final RawNoticesJsonLoader _loadRawJson;
  final ReadOverridesReader _readPersistedOverrides;
  final NoticeMockApiHooks _hooks;

  List<NoticeModel>? _inMemoryNotices;

  /// Clears in-memory notices so the next request re-hydrates from seed JSON
  /// and persisted read overrides.
  void resetInMemoryCache() {
    _inMemoryNotices = null;
  }

  Future<List<NoticeModel>> _ensureSeeded() async {
    if (_inMemoryNotices != null) {
      return _inMemoryNotices!;
    }

    final rawString = await _loadRawJson();
    final decoded = jsonDecode(rawString);
    if (decoded is! Map<String, dynamic> || decoded['notices'] is! List) {
      throw const NoticeDataException(
        'invalid_seed_data',
        'Seed notices JSON is missing a valid notices array.',
      );
    }

    final overrides = _readPersistedOverrides();
    final rawList = decoded['notices'] as List<dynamic>;
    _inMemoryNotices = rawList
        .whereType<Map<String, dynamic>>()
        .map(NoticeModel.fromJson)
        .map((model) {
          final override = overrides[model.id];
          if (override == null) return model;
          return model.copyWith(isRead: override);
        })
        .toList(growable: false);

    return _inMemoryNotices!;
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final method = options.method.toUpperCase();
    final path = options.path;

    if (method == 'GET' && path == '/notices') {
      final delay = _hooks.getLoadDelay();
      if (delay > Duration.zero) {
        await Future<void>.delayed(delay);
      }

      if (_hooks.consumeFailNextLoad()) {
        return _jsonResponse(
          statusCode: 503,
          body: <String, dynamic>{
            'error': 'service_unavailable',
            'message': 'Simulated load failure.',
          },
        );
      }

      if (_hooks.consumeEmptyNextLoad()) {
        return _jsonResponse(
          statusCode: 200,
          body: <String, dynamic>{
            'server_time': DateTime.now().toUtc().toIso8601String(),
            'notices': <Map<String, dynamic>>[],
          },
        );
      }

      final notices = await _ensureSeeded();
      final filter = options.queryParameters['filter']?.toString();
      final filtered = filter == 'unread'
          ? notices.where((n) => !n.isRead).toList(growable: false)
          : notices;

      return _jsonResponse(
        statusCode: 200,
        body: <String, dynamic>{
          'server_time': DateTime.now().toUtc().toIso8601String(),
          'notices': filtered.map((n) => n.toJson()).toList(growable: false),
        },
      );
    }

    if (method == 'POST' && path == '/notices/read-all') {
      final delay = _hooks.getSaveDelay?.call() ?? AppConstants.mockSaveDelay;
      if (delay > Duration.zero) {
        await Future<void>.delayed(delay);
      }

      if (_hooks.consumeFailNextSave()) {
        return _jsonResponse(
          statusCode: 500,
          body: <String, dynamic>{
            'error': 'save_failed',
            'message': 'Simulated mark-all save failure.',
          },
        );
      }

      final notices = await _ensureSeeded();
      var updatedCount = 0;
      _inMemoryNotices = notices
          .map((notice) {
            if (!notice.isRead) {
              updatedCount++;
              return notice.copyWith(isRead: true);
            }
            return notice;
          })
          .toList(growable: false);

      return _jsonResponse(
        statusCode: 200,
        body: <String, dynamic>{'updated': updatedCount},
      );
    }

    final singleToggleMatch = RegExp(r'^/notices/([^/]+)/(read|unread)$')
        .firstMatch(path);
    if (method == 'POST' && singleToggleMatch != null) {
      final delay = _hooks.getSaveDelay?.call() ?? AppConstants.mockSaveDelay;
      if (delay > Duration.zero) {
        await Future<void>.delayed(delay);
      }

      if (_hooks.consumeFailNextSave()) {
        return _jsonResponse(
          statusCode: 500,
          body: <String, dynamic>{
            'error': 'save_failed',
            'message': 'Simulated single-notice save failure.',
          },
        );
      }

      final noticeId = singleToggleMatch.group(1)!;
      final markAsRead = singleToggleMatch.group(2) == 'read';
      final notices = await _ensureSeeded();
      final index = notices.indexWhere((n) => n.id == noticeId);

      if (index == -1) {
        return _jsonResponse(
          statusCode: 404,
          body: <String, dynamic>{
            'error': 'not_found',
            'message': 'Notice not found.',
          },
        );
      }

      final updated = notices[index].copyWith(isRead: markAsRead);
      final mutable = List<NoticeModel>.of(notices);
      mutable[index] = updated;
      _inMemoryNotices = List<NoticeModel>.unmodifiable(mutable);

      return _jsonResponse(
        statusCode: 200,
        body: <String, dynamic>{'id': updated.id, 'is_read': updated.isRead},
      );
    }

    return _jsonResponse(
      statusCode: 404,
      body: <String, dynamic>{'error': 'unknown_endpoint'},
    );
  }

  ResponseBody _jsonResponse({
    required int statusCode,
    required Map<String, dynamic> body,
  }) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// High-level Dio client wrapper over [NoticeMockHttpAdapter].
class NoticeMockApi {
  NoticeMockApi({required this._dio, required this._adapter});

  factory NoticeMockApi.create({
    required ReadOverridesReader readPersistedOverrides,
    required NoticeMockApiHooks hooks,
    RawNoticesJsonLoader? loadRawJson,
  }) {
    final adapter = NoticeMockHttpAdapter(
      loadRawJson:
          loadRawJson ??
          () => rootBundle.loadString(AppConstants.noticesAssetPath),
      readPersistedOverrides: readPersistedOverrides,
      hooks: hooks,
    );
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.mockBaseUrl,
        contentType: Headers.jsonContentType,
        responseType: ResponseType.json,
      ),
    )..httpClientAdapter = adapter;

    return NoticeMockApi(dio: dio, adapter: adapter);
  }

  final Dio _dio;
  final NoticeMockHttpAdapter _adapter;

  Future<NoticesResponseModel> fetchNotices({bool unreadOnly = false}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly
            ? const <String, dynamic>{'filter': 'unread'}
            : null,
      );
      final data = response.data;
      if (data == null) {
        throw const NoticeDataException('empty_response');
      }
      return NoticesResponseModel.fromJson(data);
    } on DioException catch (e) {
      throw NoticeDataException('fetch_failed', e.message);
    } on FormatException catch (e) {
      throw NoticeDataException('invalid_format', e.message);
    }
  }

  Future<bool> markAsRead(String noticeId) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/$noticeId/read',
      );
      final data = response.data;
      if (data == null || data['is_read'] != true) {
        throw const NoticeDataException('invalid_read_response');
      }
      return true;
    } on DioException catch (e) {
      throw NoticeDataException('mark_read_failed', e.message);
    }
  }

  Future<bool> markAsUnread(String noticeId) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/$noticeId/unread',
      );
      final data = response.data;
      if (data == null || data['is_read'] != false) {
        throw const NoticeDataException('invalid_unread_response');
      }
      return false;
    } on DioException catch (e) {
      throw NoticeDataException('mark_unread_failed', e.message);
    }
  }

  Future<int> markAllAsRead() async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      final data = response.data;
      if (data == null || data['updated'] is! int) {
        throw const NoticeDataException('invalid_mark_all_response');
      }
      return data['updated'] as int;
    } on DioException catch (e) {
      throw NoticeDataException('mark_all_failed', e.message);
    }
  }

  void resetInMemoryState() {
    _adapter.resetInMemoryCache();
  }
}
