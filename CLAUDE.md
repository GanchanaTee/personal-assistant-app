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
- **Imports**: Always use relative imports for files within the same feature. Use package imports for `core` or `services`.

## 📋 Common Commands
- Run Debug: `flutter run`
- Unit Tests: `flutter test`
