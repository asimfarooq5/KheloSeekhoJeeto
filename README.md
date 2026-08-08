# SeekhoKheloJeeto

## Overview

SeekhoKheloJeeto is a long-term educational platform for children — learn, play, and grow.

## Vision

A long-term educational platform for children — learn, play, and grow.

## Current Phase

Phase 0: Project Foundation. Application shell, design tokens, and asset/l10n
scaffolding are in place. No features have been implemented yet.

## Tech Stack

- Flutter (stable channel)
- Dart
- Material 3

### Target Platforms

- Web
- Android
- Windows
- Linux

## Folder Structure

```
lib/
  core/
    config/       # App-wide configuration
    constants/    # Constant values
    theme/        # Theming and styling
    routing/      # Navigation and routing
    utils/        # Utility helpers
    services/     # Core services
    extensions/   # Dart extension methods
    errors/       # Error and exception types
  shared/
    widgets/      # Reusable widgets shared across features
    models/       # Shared data models
  features/       # Feature-first modules

assets/
  images/
  audio/
  fonts/
  animations/
    lottie/
    rive/

games/            # Game modules

docs/             # Project documentation

test/             # Tests
```

## Development Setup

1. Install [Flutter](https://docs.flutter.dev/get-started/install) (stable channel).
2. Fetch dependencies:
   ```
   flutter pub get
   ```
3. Run static analysis:
   ```
   flutter analyze
   ```
4. Run tests:
   ```
   flutter test
   ```
5. Run the app on a target platform:
   ```
   flutter run -d chrome    # Web
   flutter run -d android   # Android
   flutter run -d windows   # Windows
   flutter run -d linux     # Linux
   ```

## Development Rules

- Feature-first architecture: each feature is self-contained under `lib/features/`.
- Shared, reusable code lives under `lib/shared/`.
- Cross-cutting, app-wide concerns live under `lib/core/`.
- Material 3 is used throughout the app.
- Strict analysis options are enforced; the project must have zero warnings.
- No feature, screen, or business logic is added ahead of its corresponding task.
