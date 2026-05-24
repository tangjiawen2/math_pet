# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Math Pet (数学宠物) - A children's educational game app where kids learn math by answering arithmetic questions to raise virtual pets. Built with Flutter.

## Build Commands

```bash
# Install dependencies
flutter pub get

# Run the app (Windows)
flutter run -d windows

# Run the app (debug mode)
flutter run

# Build Windows release
flutter build windows --release

# Analyze code for errors
flutter analyze

# Run tests
flutter test
```

## Architecture

This project follows a layered architecture pattern:

```
lib/
├── main.dart              # Entry point with ProviderScope
├── core/                  # Infrastructure layer
│   ├── theme/            # AppTheme, AppColors, AppTextStyles
│   └── router/           # go_router configuration (AppRouter)
├── data/                  # Data layer
│   ├── models/           # Hive data models with adapters
│   │   ├── pet/          # Pet, PetType, PetState
│   │   ├── user/         # UserProfile, UserSettings
│   │   ├── question/     # Question, QuestionRecord, DifficultyConfig
│   │   └── inventory/    # Item, ItemType, InventoryItem
│   └── services/         # StorageService (Hive initialization)
└── presentation/          # UI layer
    ├── providers/        # Riverpod StateNotifiers
    │   ├── user_provider.dart
    │   ├── pet_provider.dart
    │   ├── game_provider.dart
    │   └── inventory_provider.dart
    └── pages/            # UI pages (each with its own directory)
```

## Key Patterns

### State Management (Riverpod)

- Use `StateNotifier<AsyncValue<T>>` for async data loading
- Providers access each other via `ref.read()` - e.g., `GameNotifier` updates both `userProvider` (coins/stats) and `petProvider` (experience)
- Example pattern:
  ```dart
  final myProvider = StateNotifierProvider<MyNotifier, AsyncValue<MyData>>((ref) {
    return MyNotifier(ref);
  });
  ```

### Data Persistence (Hive)

- All models extend `HiveObject` and use `@HiveType` annotations
- TypeId allocation: Pet (0-2), UserProfile (10-12), QuestionRecord (20), Item (30-32)
- Adapters are manually written in `.g.dart` files (not generated)
- Initialize in `StorageService.initialize()` before app starts

### Routing

- Uses `go_router` with simple path-based routes
- App flow: `/splash` → `/welcome` (new user) or `/` (home)
- Navigation: `context.go('/path')` or `context.push('/path')`

## Core Features

1. **Question System**: `GameNotifier.generateQuestion()` creates questions based on grade level and adaptive difficulty
2. **Pet System**: Pets have `PetState` (hunger, cleanliness, happiness, health) that decays over time
3. **Inventory System**: `ItemData.allItems` contains all available items; `InventoryProvider` manages ownership
4. **Parent Controls**: PIN-protected section at `/parent` with study reports

## Adding New Features

- **New data model**: Create in `data/models/`, add Hive adapter in `.g.dart`, register in `StorageService`
- **New page**: Create in `presentation/pages/`, add route in `AppRouter`
- **New provider**: Create `StateNotifier` in `presentation/providers/`, expose via `StateNotifierProvider`
