# Flutter Reusable Widget Template

```dart
import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_colors.dart';

/// ExampleCardWidget renders reusable card content.
class ExampleCardWidget extends StatelessWidget {
  const ExampleCardWidget({
    required this.title,
    required this.description,
    required this.onTap,
    super.key,
  });

  final String title;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                description,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

---

# Widget Standards

Widgets MUST:

- remain reusable
- remain presentation-focused
- avoid business logic
- avoid direct API calls

---

# Composition Standards

Widgets SHOULD:

- prefer composition over inheritance
- remain modular
- minimize deep widget trees

---

# Reusability Standards

Reusable widgets SHOULD:

- expose configurable inputs
- avoid feature-specific assumptions
- support multiple layouts

---

# Stateless Standards

Widgets SHOULD:

- prefer StatelessWidget when possible
- minimize mutable local state

---

# State Ownership Standards

Widgets SHOULD:

- delegate state ownership externally
- avoid hidden mutable behavior

---

# Accessibility Standards

Widgets SHOULD:

- support semantic labels
- support screen readers
- support keyboard navigation
- support dynamic font scaling

---

# Localization Standards

Widgets MUST:

- avoid hardcoded user-facing text
- support localized rendering
- support runtime locale switching

---

# Theme Standards

Widgets SHOULD:

- use centralized theme tokens
- avoid hardcoded colors
- avoid duplicated spacing values

---

# Responsive Standards

Widgets SHOULD:

- support multiple screen sizes
- support adaptive layouts
- support tablet rendering

---

# Animation Standards

Widgets SHOULD:

- keep animations lightweight
- avoid unnecessary rebuilds
- support reduced-motion settings

---

# Performance Standards

Widgets SHOULD:

- use const constructors
- minimize rebuild scope
- avoid unnecessary allocations
- optimize large list rendering

---

# Error Rendering Standards

Widgets SHOULD:

- support graceful fallbacks
- avoid rendering crashes
- validate nullable inputs safely

---

# Security Standards

Widgets MUST:

- sanitize external content
- avoid exposing sensitive data
- validate auth-dependent rendering

---

# Testing Standards

Widgets SHOULD test:

- rendering behavior
- accessibility behavior
- responsive layouts
- localized rendering
- interaction behavior

---

# AI Agent Rules

Generated widgets MUST:

- remain reusable
- remain accessible
- remain localization-ready
- remain testable
- avoid business logic leakage
- support scalable UI architecture
