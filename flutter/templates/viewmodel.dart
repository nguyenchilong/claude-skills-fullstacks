# Flutter ViewModel Template

```dart
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/errors/app_exception.dart';
import '../../core/logger/app_logger.dart';
import '../../domain/models/example_item.dart';
import '../../domain/repositories/example_repository.dart';

final exampleViewModelProvider = StateNotifierProvider.autoDispose<
    ExampleViewModel,
    ExampleViewState>(
  (ref) {
    final repository = ref.watch(exampleRepositoryProvider);

    return ExampleViewModel(repository: repository);
  },
);

/// ExampleViewState represents UI-safe state.
class ExampleViewState {
  const ExampleViewState({
    required this.items,
    required this.isLoading,
    required this.hasError,
    required this.errorMessage,
    required this.nextCursor,
    required this.hasMore,
  });

  factory ExampleViewState.initial() {
    return const ExampleViewState(
      items: [],
      isLoading: false,
      hasError: false,
      errorMessage: '',
      nextCursor: null,
      hasMore: true,
    );
  }

  final List<ExampleItem> items;
  final bool isLoading;
  final bool hasError;
  final String errorMessage;
  final String? nextCursor;
  final bool hasMore;

  ExampleViewState copyWith({
    List<ExampleItem>? items,
    bool? isLoading,
    bool? hasError,
    String? errorMessage,
    String? nextCursor,
    bool? hasMore,
  }) {
    return ExampleViewState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
      nextCursor: nextCursor ?? this.nextCursor,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}

/// ExampleViewModel coordinates UI state and business flows.
class ExampleViewModel extends StateNotifier<ExampleViewState> {
  ExampleViewModel({
    required ExampleRepository repository,
  })  : _repository = repository,
        super(ExampleViewState.initial());

  final ExampleRepository _repository;

  bool _isDisposed = false;

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  /// Initializes the screen.
  Future<void> initialize() async {
    if (state.items.isNotEmpty) {
      return;
    }

    await loadInitial();
  }

  /// Loads initial page.
  Future<void> loadInitial() async {
    _setLoading(true);
    _clearError();

    try {
      final result = await _repository.fetchItems();

      if (_isDisposed) {
        return;
      }

      state = state.copyWith(
        items: result.items,
        nextCursor: result.nextCursor,
        hasMore: result.hasMore,
      );
    } on AppException catch (error, stackTrace) {
      AppLogger.error(
        'Failed to load items',
        error,
        stackTrace,
      );

      _setError(error.message);
    } catch (error, stackTrace) {
      AppLogger.error(
        'Unexpected error while loading items',
        error,
        stackTrace,
      );

      _setError('Unexpected error occurred');
    } finally {
      _setLoading(false);
    }
  }

  /// Loads additional cursor-based pages.
  Future<void> loadMore() async {
    if (state.isLoading || !state.hasMore) {
      return;
    }

    _setLoading(true);

    try {
      final result = await _repository.fetchItems(
        cursor: state.nextCursor,
      );

      if (_isDisposed) {
        return;
      }

      state = state.copyWith(
        items: [...state.items, ...result.items],
        nextCursor: result.nextCursor,
        hasMore: result.hasMore,
      );
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to load more items',
        error,
        stackTrace,
      );
    } finally {
      _setLoading(false);
    }
  }

  /// Refreshes the screen.
  Future<void> refresh() async {
    state = ExampleViewState.initial();

    await loadInitial();
  }

  /// Reloads current state.
  Future<void> reload() async {
    await loadInitial();
  }

  /// Opens item details.
  void openItem(int itemId) {
    AppLogger.info(
      'Opening item details',
      metadata: {
        'itemId': itemId,
      },
    );

    // TODO:
    // Navigate through router/coordinator.
  }

  void _setLoading(bool value) {
    if (_isDisposed) {
      return;
    }

    state = state.copyWith(
      isLoading: value,
    );
  }

  void _clearError() {
    if (_isDisposed) {
      return;
    }

    state = state.copyWith(
      hasError: false,
      errorMessage: '',
    );
  }

  void _setError(String message) {
    if (_isDisposed) {
      return;
    }

    state = state.copyWith(
      hasError: true,
      errorMessage: message,
    );
  }
}
```

---

# ViewModel Standards

ViewModels MUST:

- coordinate UI state
- avoid rendering UI directly
- avoid framework-heavy dependencies
- remain testable

---

# Repository Standards

ViewModels SHOULD:

- communicate through repositories/services
- avoid direct HTTP client usage
- avoid database logic

---

# Cursor Pagination Standards

ViewModels SHOULD:

- prefer cursor pagination
- track hasMore state
- avoid duplicate requests

---

# Error Handling Standards

ViewModels SHOULD:

- centralize error handling
- support localized messages
- avoid leaking raw backend exceptions

---

# State Mutation Standards

State updates SHOULD:

- remain immutable
- remain predictable
- remain atomic

Avoid mutating collections directly.

---

# Concurrency Standards

ViewModels SHOULD:

- prevent duplicate requests
- handle stale responses safely
- handle lifecycle disposal safely

---

# Realtime Standards

ViewModels MAY:

- subscribe to realtime streams
- coordinate websocket events
- synchronize cache updates

---

# Offline Standards

ViewModels SHOULD:

- support offline-safe state
- support cache-first rendering
- support retry flows

---

# Security Standards

ViewModels MUST:

- avoid storing secrets unnecessarily
- clear sensitive state on logout
- validate authorization state

---

# Logging Standards

ViewModels SHOULD:

- log important flows
- avoid sensitive data logging
- support trace correlation

---

# Testing Standards

ViewModels SHOULD test:

- loading states
- pagination behavior
- error states
- retry behavior
- realtime updates
- disposal behavior

---

# AI Agent Rules

Generated ViewModels MUST:

- remain deterministic
- remain testable
- avoid business logic duplication
- support immutable state
- support scalable architecture
- support cursor pagination
