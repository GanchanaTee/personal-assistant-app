# Personal assistant app - Flutter Project Guide

## 🏗 Project Architecture

This project follows a **Feature-first Layered Architecture**. Each domain-specific functionality is encapsulated within its own folder under `lib/features/`.

### Folder Structure

- `lib/core/`: Global shared code (routes, themes, constants, network clients).
- `lib/features/`: Business modules.
  - `[feature_name]/data/`: Models, Repositories, and Data Sources.
  - `[feature_name]/logic/`: State management (Providers/Controllers).
  - `[feature_name]/presentation/`: UI Layer (Screens & Widgets).
- `lib/services/`: Low-level platform/infrastructure services (API, Local Storage).

## 🧭 Routing System

We use **GoRouter** with `StatefulShellRoute` to maintain state across Bottom Navigation tabs.

- Routes are defined in: `lib/core/routes/router.dart`
- Route names are stored in: `lib/core/routes/app_routes.dart`
- **Main Wrapper**: The `MainScreen` acts as a navigation shell using `StatefulNavigationShell`.

## 🛠 Coding Standards

- **Naming Convention**:
  - Files: `snake_case.dart`
  - Classes: `PascalCase`
  - Variables/Functions: `camelCase`
- **Widgets**: Use `StatelessWidget` by default. Use `StatefulWidget` only when local state is required.

## 🔌 Import & Path Rules

- **Internal Feature Imports**: Use **Relative paths** (e.g., `../../logic/my_provider.dart`) when importing files within the same feature module.
- **Cross-Feature Imports**: Use **Package paths** (e.g., `package:my_app/core/widgets/button.dart`) when importing from `core`, `services`, or other features.
- **Barrel Files**: Create a `[feature_name].dart` at the root of each feature to export public components, reducing import clutter.
- **Ordering**:
  1. Dart imports
  2. Package imports (Flutter, Third-party)
  3. Project imports (Absolute/Package)
  4. Relative imports

## 📋 Common Commands

- Run Debug: `flutter run`
- Unit Tests: `flutter test`
- Fix Imports: `dart fix --apply`
- Re-generate Code: `flutter pub run build_runner build --delete-conflicting-outputs`
