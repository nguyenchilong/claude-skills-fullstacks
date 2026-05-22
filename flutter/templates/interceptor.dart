# Flutter Interceptor Template

```dart
import 'dart:async';

import 'package:dio/dio.dart';

import '../../core/logger/app_logger.dart';
import '../../core/storage/secure_storage_service.dart';
import '../../core/constants/http_headers.dart';

/// AppAuthInterceptor injects auth headers and handles token refresh.
class AppAuthInterceptor extends Interceptor {
  AppAuthInterceptor({
    required SecureStorageService secureStorageService,
    required Dio dio,
  })  : _secureStorageService = secureStorageService,
        _dio = dio;

  final SecureStorageService _secureStorageService;
  final Dio _dio;

  bool _isRefreshing = false;
  final List<Completer<void>> _refreshQueue = [];

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await _secureStorageService.getAccessToken();

      if (token != null && token.isNotEmpty) {
        options.headers[HttpHeaders.authorization] =
            'Bearer $token';
      }

      handler.next(options);
    } catch (error, stackTrace) {
      AppLogger.error(
        'Request interception failed',
        error,
        stackTrace,
      );

      handler.next(options);
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401) {
      handler.next(err);
      return;
    }

    try {
      await _refreshAccessToken();

      final requestOptions = err.requestOptions;

      final token = await _secureStorageService.getAccessToken();

      requestOptions.headers[HttpHeaders.authorization] =
          'Bearer $token';

      final response = await _dio.fetch(requestOptions);

      handler.resolve(response);
    } catch (error, stackTrace) {
      AppLogger.error(
        'Token refresh failed',
        error,
        stackTrace,
      );

      handler.next(err);
    }
  }

  Future<void> _refreshAccessToken() async {
    if (_isRefreshing) {
      final completer = Completer<void>();
      _refreshQueue.add(completer);

      return completer.future;
    }

    _isRefreshing = true;

    try {
      final refreshToken =
          await _secureStorageService.getRefreshToken();

      if (refreshToken == null || refreshToken.isEmpty) {
        throw Exception('Missing refresh token');
      }

      // TODO:
      // Execute refresh token request.

      await _secureStorageService.saveAccessToken(
        'new_access_token',
      );

      for (final completer in _refreshQueue) {
        completer.complete();
      }

      _refreshQueue.clear();
    } finally {
      _isRefreshing = false;
    }
  }
}
```

---

# Interceptor Standards

Interceptors MUST:

- centralize transport behavior
- centralize authentication handling
- centralize logging/tracing
- avoid UI dependencies

---

# Authentication Standards

Interceptors SHOULD:

- inject JWT tokens safely
- support token refresh
- prevent duplicate refresh requests
- support revoked-session cleanup

---

# CSRF Standards

Interceptors SHOULD:

- inject CSRF headers safely
- refresh expired CSRF tokens
- avoid stale CSRF reuse

---

# Retry Standards

Interceptors SHOULD:

- support retry handling
- support exponential backoff
- avoid infinite retry loops

---

# Logging Standards

Interceptors SHOULD:

- log request failures
- log timeout failures
- avoid sensitive payload logging

---

# Security Standards

Interceptors MUST:

- avoid logging secrets
- avoid logging tokens
- validate HTTPS usage
- clear auth state safely on logout

---

# Realtime Standards

Realtime interceptors SHOULD:

- coordinate websocket auth refresh
- support reconnect-safe tokens
- support heartbeat validation

---

# Offline Standards

Interceptors SHOULD:

- support connectivity awareness
- support offline-safe retry behavior
- support queue-safe mutations

---

# Error Handling Standards

Interceptors SHOULD:

- normalize transport failures
- normalize timeout failures
- normalize connectivity failures

---

# Queue Standards

Refresh queues SHOULD:

- prevent duplicate token refresh calls
- synchronize concurrent requests safely
- avoid race conditions

---

# Performance Standards

Interceptors SHOULD:

- remain lightweight
- avoid blocking UI threads
- avoid heavy synchronous operations

---

# Testing Standards

Interceptors SHOULD test:

- token refresh handling
- concurrent refresh requests
- retry behavior
- CSRF injection
- timeout handling

---

# AI Agent Rules

Generated interceptors MUST:

- remain transport-focused
- remain reusable
- support secure auth handling
- support concurrency-safe refresh flows
- support scalable networking architecture
- avoid UI/business logic leakage
