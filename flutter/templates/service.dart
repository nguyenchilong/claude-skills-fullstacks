# Flutter Service Template

```dart
import '../../core/errors/app_exception.dart';
import '../../core/logger/app_logger.dart';
import '../../data/clients/api_client.dart';
import '../../data/models/example_item_model.dart';

final exampleServiceProvider = Provider<ExampleService>(
  (ref) {
    final apiClient = ref.watch(apiClientProvider);

    return ExampleService(
      apiClient: apiClient,
    );
  },
);

/// ExampleService handles low-level API communication.
class ExampleService {
  ExampleService({
    required ApiClient apiClient,
  }) : _apiClient = apiClient;

  final ApiClient _apiClient;

  /// Fetches paginated items.
  Future<ExampleItemsResponseModel> fetchItems({
    String? cursor,
  }) async {
    try {
      final response = await _apiClient.get(
        '/v1/examples',
        queryParameters: {
          if (cursor != null) 'cursor': cursor,
        },
      );

      return ExampleItemsResponseModel.fromJson(response.data);
    } on ApiException catch (error, stackTrace) {
      AppLogger.error(
        'API request failed',
        error,
        stackTrace,
      );

      throw AppException(
        message: error.localizedMessage,
      );
    } catch (error, stackTrace) {
      AppLogger.error(
        'Unexpected service error',
        error,
        stackTrace,
      );

      throw AppException(
        message: 'service.unexpectedError',
      );
    }
  }
}
```

---

# Service Standards

Services MUST:

- isolate transport communication
- isolate HTTP/WebSocket/GraphQL logic
- avoid UI dependencies
- avoid business logic

---

# API Standards

Services SHOULD:

- centralize endpoint access
- centralize headers
- centralize retry handling
- centralize interceptors

---

# Serialization Standards

Services SHOULD:

- deserialize responses safely
- validate malformed payloads
- normalize transport formats

---

# Cursor Pagination Standards

Services SHOULD:

- support cursor parameters
- support pagination metadata
- support incremental loading

---

# Authentication Standards

Services SHOULD:

- inject JWT tokens safely
- support token refresh
- support revoked-session cleanup

---

# CSRF Standards

Services SHOULD:

- support CSRF headers when required
- refresh CSRF tokens safely
- avoid stale CSRF reuse

---

# GraphQL Standards

GraphQL services SHOULD:

- centralize query execution
- centralize subscriptions
- centralize mutation handling

---

# Realtime Standards

Realtime services SHOULD:

- support reconnect logic
- support heartbeat handling
- support stale-session cleanup

---

# Error Handling Standards

Services SHOULD:

- normalize API failures
- normalize timeout failures
- normalize connectivity failures

Avoid exposing raw backend payloads.

---

# Retry Standards

Services SHOULD:

- support exponential backoff
- support retry limits
- avoid infinite retry loops

---

# Security Standards

Services MUST:

- avoid logging secrets
- avoid exposing sensitive payloads
- validate secure TLS usage

---

# Timeout Standards

Services SHOULD:

- define connection timeouts
- define receive timeouts
- define websocket heartbeat timeouts

---

# Offline Standards

Services SHOULD:

- support queued retries
- support offline-safe mutations
- support connectivity awareness

---

# Logging Standards

Services SHOULD:

- support request tracing
- support correlation IDs
- avoid sensitive payload logging

---

# Testing Standards

Services SHOULD test:

- transport failures
- malformed responses
- retry behavior
- token refresh flows
- timeout handling

---

# AI Agent Rules

Generated services MUST:

- remain transport-focused
- remain reusable
- remain testable
- support secure authentication
- support scalable networking
- avoid business logic leakage
