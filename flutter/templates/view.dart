# Flutter View Template

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_spacing.dart';
import '../../shared/widgets/app_loading_indicator.dart';
import '../view_models/example_view_model.dart';

/// ExampleView renders the Example feature UI.
///
/// Responsibilities:
/// - Render UI state.
/// - Forward user interactions.
/// - Avoid business logic.
class ExampleView extends ConsumerStatefulWidget {
  const ExampleView({super.key});

  @override
  ConsumerState<ExampleView> createState() => _ExampleViewState();
}

class _ExampleViewState extends ConsumerState<ExampleView> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(exampleViewModelProvider.notifier).initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(exampleViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Example'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: _buildBody(state),
        ),
      ),
    );
  }

  Widget _buildBody(ExampleViewState state) {
    if (state.isLoading) {
      return const Center(
        child: AppLoadingIndicator(),
      );
    }

    if (state.hasError) {
      return _ErrorState(
        message: state.errorMessage,
        onRetry: _handleRetry,
      );
    }

    if (state.items.isEmpty) {
      return const _EmptyState();
    }

    return RefreshIndicator(
      onRefresh: _handleRefresh,
      child: ListView.separated(
        itemCount: state.items.length,
        separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (context, index) {
          final item = state.items[index];

          return _ItemCard(
            item: item,
            onTap: () => _handleItemTap(item.id),
          );
        },
      ),
    );
  }

  Future<void> _handleRefresh() async {
    await ref.read(exampleViewModelProvider.notifier).refresh();
  }

  Future<void> _handleRetry() async {
    await ref.read(exampleViewModelProvider.notifier).reload();
  }

  void _handleItemTap(int itemId) {
    ref.read(exampleViewModelProvider.notifier).openItem(itemId);
  }
}

class _ItemCard extends StatelessWidget {
  const _ItemCard({
    required this.item,
    required this.onTap,
  });

  final ExampleItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(item.title),
        subtitle: Text(item.description),
        onTap: onTap,
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('No data available'),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(message),
          const SizedBox(height: AppSpacing.md),
          ElevatedButton(
            onPressed: onRetry,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
```

---

# View Standards

Views MUST:

- remain presentation-focused
- avoid business logic
- avoid direct repository access
- delegate logic to ViewModels

---

# Lifecycle Standards

Views SHOULD:

- initialize safely
- avoid duplicate API calls
- clean up subscriptions

---

# UI State Standards

Views SHOULD support:

- loading states
- error states
- empty states
- success states

---

# Pagination Standards

Views SHOULD:

- support cursor pagination
- support infinite scrolling
- avoid duplicated page loading

---

# Accessibility Standards

Views SHOULD:

- support semantic labels
- support dynamic font scaling
- support responsive layouts

---

# Security Standards

Views MUST:

- avoid exposing sensitive data unnecessarily
- validate auth-dependent navigation

---

# AI Agent Rules

Generated views MUST:

- remain lean
- remain reusable
- remain testable
- avoid business logic
- support loading/error/empty states
- support scalable Flutter architecture
