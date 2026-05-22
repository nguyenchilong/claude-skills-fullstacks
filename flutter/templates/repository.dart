# Flutter Repository Template

```dart
import '../../core/errors/app_exception.dart';
import '../../core/logger/app_logger.dart';
import '../../data/datasources/remote/example_remote_data_source.dart';
import '../../data/models/example_item_model.dart';
import '../../domain/models/example_item.dart';
import '../../domain/repositories/example_repository.dart';

final exampleRepositoryProvider = Provider<ExampleRepository>(
  (ref) {
    final remoteDataSource = ref.watch(exampleRemoteDataSourceProvider);

    return ExampleRepositoryImpl(
      remoteDataSource: remoteDataSource,
    );
  },
);

/// ExampleRepositoryImpl coordinates data retrieval and transformation.
class ExampleRepositoryImpl implements ExampleRepository {
  ExampleRepositoryImpl({
    required ExampleRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final ExampleRemoteDataSource _remoteDataSource;

  /// Fetches paginated items.
  @override
  Future<CursorPaginationResult<ExampleItem>> fetchItems({
    String? cursor,
  }) async {
    try {
      final response = await _remoteDataSource.fetchItems(
        cursor: cursor,
      );

      return CursorPaginationResult<ExampleItem>(
        items: response.items
            .map(_mapItem)
            .toList(growable: false),
        nextCursor: response.nextCursor,
        hasMore: response.hasMore,
      );
    } on AppException {
      rethrow;
    } catch (error, stackTrace) {
      AppLogger.error(
        'Repository fetchItems failed',
        error,
        stackTrace,
      );

      throw AppException(
        message: 'repository.fetchFailed',
      );
    }
  }

  ExampleItem _mapItem(ExampleItemModel model) {
    return ExampleItem(
      id: model.id,
      title: model.title,
      description: model.description,
      createdAt: model.createdAt,
    );
  }
}
```

---

# Repository Standards

Repositories MUST:

- abstract data sources
- isolate transformation logic
- isolate cache coordination
- isolate pagination handling

---

# Data Source Standards

Repositories SHOULD:

- communicate through data sources
- avoid direct widget coupling
- avoid UI dependencies

---

# Mapping Standards

Repositories SHOULD:

- centralize DTO-to-domain mapping
- centralize domain normalization
- avoid leaking API schemas into UI

---

# Cursor Pagination Standards

Repositories SHOULD:

- support cursor pagination
- support incremental loading
- support cache merging safely

---

# Offline Standards

Repositories SHOULD:

- support cache-first flows
- support stale fallback behavior
- support offline queue replay

---

# Realtime Standards

Repositories MAY:

- synchronize websocket updates
- merge realtime events safely
- coordinate cache invalidation

---

# Error Handling Standards

Repositories SHOULD:

- normalize backend exceptions
- normalize transport failures
- avoid leaking raw API errors

---

# Retry Standards

Repositories SHOULD:

- support safe retries
- avoid duplicate mutations
- support idempotent operations

---

# Security Standards

Repositories MUST:

- avoid storing secrets unnecessarily
- sanitize sensitive logs
- clear auth-sensitive cache on logout

---

# Caching Standards

Repositories SHOULD:

- define cache ownership clearly
- support cache invalidation
- support stale-while-revalidate flows

---

# Performance Standards

Repositories SHOULD:

- avoid duplicate network calls
- batch requests intentionally
- optimize pagination merging

---

# Testing Standards

Repositories SHOULD test:

- pagination behavior
- transformation logic
- error normalization
- cache invalidation
- offline fallback behavior

---

# AI Agent Rules

Generated repositories MUST:

- remain testable
- remain deterministic
- isolate data concerns
- support cursor pagination
- support cache-safe architecture
- avoid UI dependencies
