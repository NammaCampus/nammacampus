# Coding Patterns & Best Practices

## 1. Feature-First Clean Architecture
Logic is organized by feature rather than layer. Each feature folder (e.g., `features/auth/`) contains its own:
- `data/`: Repositories and Data Sources.
- `domain/`: Models (Freezed) and Logic.
- `presentation/`: UI and Notifiers.

## 2. State Management (Riverpod 2.x)
- **Code Generation**: We strictly use `@riverpod` annotations and `riverpod_generator`.
- **Unidirectional Data Flow**: UI -> Notifier -> Repository -> Firebase.
- **Provider Access**: Use `ref.watch` in build methods and `ref.read` inside callbacks.

## 3. Navigation (GoRouter)
- **Declarative Routing**: All routes are defined in `app_router.dart`.
- **Stateful Navigation**: Use `StatefulShellRoute.indexedStack` for features like Home and Profile to maintain their scroll state and navigation history when switching tabs.
- **Redirection Logic**: Centralized auth guard in `GoRouter.redirect` to handle Splash, Onboarding, and Login transitions.

## 4. Data Modeling (Freezed)
- **Immutability**: All data models use `@freezed` to ensure state cannot be mutated accidentally.
- **Serialization**: `json_serializable` is used for consistent Firestore document conversion.
- **Sealed Classes**: Used for complex states (e.g., `AsyncValue` in Riverpod) to handle Loading, Error, and Data states explicitly.

## 5. UI Components
- **Core Widgets**: Shared components like buttons and text fields reside in `lib/core/components/`.
- **Theme Injection**: Colors and typography are accessed via `AppColors` and `AppTypography` instead of hardcoded values.
