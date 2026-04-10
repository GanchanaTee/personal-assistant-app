# Personal Assistant App - Flutter Project Guide

## 🏗 Project Architecture

This project follows a **Feature-first Layered Architecture** with BLoC pattern for state management. Each domain-specific functionality is encapsulated within its own folder under `lib/features/`.

### Folder Structure

- `lib/core/`: Global shared code (routes, themes, constants, network clients).
- `lib/features/`: Business modules organized by feature.
  - `[feature_name]/bloc/`: State management with BLoC pattern.
    - `[feature]/`: Feature-specific BLoC files (event, state, bloc).
  - `[feature_name]/data/`: Data layer.
    - `entities/`: Pure domain models (business logic).
    - `models/`: Data transfer objects with JSON serialization (API communication).
    - `repositories/`: Repository abstract interfaces and implementations.
    - `providers/`: Dependency injection providers.
  - `[feature_name]/presentation/`: UI Layer.
    - `screens/`: Full-screen widgets.
    - `widgets/`: Reusable UI components.
- `lib/services/`: Low-level platform/infrastructure services (API, Local Storage).

### Example Feature Structure (Health)

```
lib/features/health/
├── bloc/
│   └── vitamin/
│       ├── vitamin_event.dart      # BLoC events
│       ├── vitamin_state.dart      # BLoC states
│       └── vitamin_bloc.dart       # Business logic
├── data/
│   ├── entities/
│   │   └── vitamin.dart            # Pure domain model
│   ├── models/
│   │   └── vitamin_model.dart      # DTO with JSON (API)
│   ├── repositories/
│   │   ├── vitamin_repository.dart      # Abstract interface
│   │   └── vitamin_repository_impl.dart # Implementation
│   └── providers/
│       └── vitamin_provider.dart   # DI wrapper
└── presentation/
    ├── screens/
    │   ├── health_screen.dart
    │   └── vitamins_screen.dart
    └── widgets/
        ├── featured_card.dart
        └── vitamins_card.dart
```

## 🧭 Routing System

We use **GoRouter** with `StatefulShellRoute` to maintain state across Bottom Navigation tabs.

- Routes are defined in: `lib/core/routes/router.dart`
- Route names are stored in: `lib/core/routes/app_routes.dart`
- **Main Wrapper**: The `MainScreen` acts as a navigation shell using `StatefulNavigationShell`.

### Sub-routes

Child routes use a nested class structure in `app_routes.dart`:

```dart
abstract class AppRoutes {
  static const String health = '/health';
  static const String vitamins = '/health/vitamins'; // Full path for navigation
}

class HealthRoutes {
  static const String vitamins = 'vitamins'; // Relative path for router
}
```

## 🎯 State Management (BLoC)

This project uses the **BLoC pattern** for state management:

- **Events**: Actions/user interactions (`AddVitamin`, `LoadVitamins`)
- **States**: UI states (`VitaminLoading`, `VitaminLoaded`, `VitaminError`)
- **BLoC**: Business logic that connects events to states
- **Repository**: Data layer (in-memory, local storage, API)

### Usage in UI

```dart
// 1. Provide BLoC at app level (app.dart)
MultiBlocProvider(
  providers: [VitaminBlocProvider.provide()],
  child: MaterialApp.router(...),
)

// 2. Consume BLoC in screen
BlocBuilder<VitaminBloc, VitaminState>(
  builder: (context, state) {
    if (state is VitaminLoaded) {
      return ListView(children: state.vitamins);
    }
    return CircularProgressIndicator();
  },
)

// 3. Dispatch events
context.read<VitaminBloc>().add(AddVitamin(vitamin));
```

## 📦 Model vs Entity Pattern

This project separates **Domain Entities** from **Data Models** to maintain clean architecture:

### **Entity** (Business Logic Layer)

- **Location**: `data/entities/`
- **Purpose**: Pure Dart classes representing business concepts
- **Characteristics**:
  - No JSON serialization logic
  - Framework-agnostic
  - Used in BLoC states and UI
  - Clean, testable, independent
- **Best Practice**: Use factory constructors for entity creation (e.g., `Vitamin.create()`)

```dart
// entities/vitamin.dart
class Vitamin extends Equatable {
  final String id;
  final String name;
  final String dosage;

  const Vitamin({
    required this.id,
    required this.name,
    required this.dosage,
  });

  // Factory constructor for creating new entities with auto-generated IDs
  factory Vitamin.create({
    required String name,
    required String dosage,
    // ... other required fields
  }) {
    return Vitamin(
      id: const Uuid().v4(),
      name: name,
      dosage: dosage,
    );
  }

  @override
  List<Object?> get props => [id, name, dosage];
}
```

**When creating entities in UI:**
```dart
// Use factory constructor for new entities
final vitamin = Vitamin.create(
  name: 'Vitamin D3',
  dosage: '1000 IU',
);

// Use default constructor for existing entities (from API/database)
final existing = Vitamin(
  id: 'abc-123',
  name: 'Vitamin D3',
  dosage: '1000 IU',
);
```

### **Model** (Data Layer)

- **Location**: `data/models/`
- **Purpose**: Data Transfer Objects (DTOs) for API communication
- **Characteristics**:
  - Contains `fromJson()` and `toJson()`
  - Maps API field names (snake_case) to Entity fields (camelCase)
  - Only used in Repository layer
  - Handles serialization/deserialization

```dart
// models/vitamin_model.dart
class VitaminModel {
  final String id;
  final String name;
  final String dosage;

  VitaminModel({...});

  factory VitaminModel.fromJson(Map<String, dynamic> json) {
    return VitaminModel(
      id: json['id'],
      name: json['name'],
      dosage: json['dosage_amount'], // API field mapping
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'dosage_amount': dosage, // API field mapping
    };
  }

  // Convert Model → Entity
  Vitamin toEntity() => Vitamin(...);

  // Convert Entity → Model
  factory VitaminModel.fromEntity(Vitamin entity) => VitaminModel(...);
}
```

### **Repository** (Converter)

- **Purpose**: Converts between Model and Entity
- **Internal Storage**: Uses Models
- **Public API**: Exposes Entities
- **File Structure**: Separated into abstract interface and implementation

```dart
// repositories/vitamin_repository.dart (Abstract Interface)
abstract class VitaminRepository {
  List<Vitamin> getVitamins();
  Vitamin? getVitaminById(String id);
  void addVitamin(Vitamin vitamin);
  void updateVitamin(Vitamin vitamin);
  void deleteVitamin(String id);
}

// repositories/vitamin_repository_impl.dart (Implementation)
class VitaminRepositoryImpl implements VitaminRepository {
  final List<VitaminModel> _models = []; // Internal: Models

  @override
  List<Vitamin> getVitamins() {
    // Model → Entity when returning to business layer
    return _models.map((m) => m.toEntity()).toList();
  }

  @override
  void addVitamin(Vitamin vitamin) {
    // Entity → Model when storing
    _models.add(VitaminModel.fromEntity(vitamin));
  }
}
```

**Benefits of Separation:**

- Easier testing (mock abstract interface)
- Multiple implementations possible (in-memory, API, cached)
- Clear contract vs implementation
- Better dependency injection

### **Benefits:**

✅ **Clean Entities** - Not tied to API structure
✅ **Easy API Changes** - Update only Models
✅ **Better Testing** - Mock Entities without JSON
✅ **Framework Independence** - Entities don't know about JSON
✅ **Single Responsibility** - Each layer has one job
✅ **Interface Segregation** - Abstract contract vs implementation

## 🗂️ Repository Pattern

This project separates repository abstract interfaces from their implementations:

### **Structure:**

```
repositories/
├── [feature]_repository.dart       # Abstract interface
└── [feature]_repository_impl.dart  # Implementation
```

### **Usage:**

**1. Abstract Interface** (`vitamin_repository.dart`)

```dart
abstract class VitaminRepository {
  List<Vitamin> getVitamins();
  void addVitamin(Vitamin vitamin);
}
```

**2. Implementation** (`vitamin_repository_impl.dart`)

```dart
class VitaminRepositoryImpl implements VitaminRepository {
  @override
  List<Vitamin> getVitamins() { /* ... */ }
}
```

**3. Provider** (`vitamin_bloc_provider.dart`)

```dart
class VitaminBlocProvider {
  static BlocProvider<VitaminBloc> provide() {
    return BlocProvider<VitaminBloc>(
      create: (context) => VitaminBloc(VitaminRepositoryImpl()),
    );
  }
}
```

### **Benefits:**

✅ **Testability** - Mock abstract interface easily
✅ **Flexibility** - Multiple implementations (API, cache, in-memory)
✅ **Clear Contract** - Interface defines what, impl defines how
✅ **Dependency Injection** - Easy to swap implementations

## 🧪 Testing

This project follows Flutter testing best practices with a mirror structure under the `test/` directory.

### Test File Structure

Tests mirror the `lib/` directory structure for easy navigation:

```
personal_assistant_app/
├── lib/
│   └── features/health/
│       ├── data/entities/vitamin.dart
│       └── bloc/vitamin/vitamin_bloc.dart
└── test/
    └── features/health/
        ├── data/entities/vitamin_test.dart
        └── bloc/vitamin/vitamin_bloc_test.dart
```

### Testing Conventions

1. **File Naming**: Append `_test.dart` to the source file name
2. **Group Tests**: Use `group()` to organize related tests
3. **Descriptive Names**: Test names should clearly describe what is being tested
4. **Arrange-Act-Assert**: Structure tests logically
5. **Mock Repositories**: Use simple implementations of abstract interfaces for testing

### Entity Tests

Test domain logic, equality, and factory constructors:

```dart
void main() {
  group('Vitamin', () {
    group('Factory Constructor - create', () {
      test('should create a Vitamin with auto-generated ID', () {
        final vitamin = Vitamin.create(
          name: 'Vitamin D3',
          dosage: '1000 IU',
          frequency: 'Once daily',
          remaining: '30/60',
          timeToEat: 'With breakfast',
        );

        expect(vitamin.id, isNotEmpty);
        expect(vitamin.name, 'Vitamin D3');
      });
    });

    group('Equatable', () {
      test('should be equal when all properties are the same', () {
        const vitamin1 = Vitamin(id: '1', name: 'D3', ...);
        const vitamin2 = Vitamin(id: '1', name: 'D3', ...);

        expect(vitamin1, equals(vitamin2));
      });
    });
  });
}
```

### BLoC Tests

Test state transitions and event handling with mock repositories:

```dart
class MockVitaminRepository implements VitaminRepository {
  final List<Vitamin> _vitamins = [];

  @override
  List<Vitamin> getVitamins() => List.unmodifiable(_vitamins);

  @override
  void addVitamin(Vitamin vitamin) => _vitamins.add(vitamin);
  // ... other methods
}

void main() {
  late MockVitaminRepository repository;
  late VitaminBloc bloc;

  setUp(() {
    repository = MockVitaminRepository();
    bloc = VitaminBloc(repository);
  });

  tearDown(() => bloc.close());

  group('AddVitamin', () {
    test('should emit [VitaminLoading, VitaminLoaded] when adding succeeds', () {
      final vitamin = const Vitamin(...);

      final expected = [
        VitaminLoading(),
        VitaminLoaded([vitamin]),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));
      bloc.add(AddVitamin(vitamin));
    });
  });
}
```

### Testing Best Practices

✅ **Mock Interfaces** - Implement abstract interfaces, not concrete classes  
✅ **Test States** - Verify state transitions in BLoC tests  
✅ **Test Equality** - Ensure Equatable works correctly for entities  
✅ **Use expectLater** - For async state emissions in BLoC  
✅ **Clean Up** - Use `tearDown()` to close BLoCs and release resources  

### Running Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/features/health/data/entities/vitamin_test.dart

# Run with coverage
flutter test --coverage
```

## 🛠 Coding Standards

- **Naming Convention**:
  - Files: `snake_case.dart`
  - Classes: `PascalCase`
  - Variables/Functions: `camelCase`
- **Widgets**: Use `StatelessWidget` by default. Use `StatefulWidget` only when local state is required.
- **BLoC Files**: Group by feature (e.g., `bloc/vitamin/` instead of `bloc/`)
- **Entities**: Use `Equatable` for value comparison in BLoC states

## 🎨 App Icons

This project uses **flutter_launcher_icons** package to automatically generate app icons for all platforms from a single source image.

### Icon Configuration

- **Source Icon**: `assets/icon.png` - Single high-resolution icon used for all platforms
- **Package**: `flutter_launcher_icons: ^0.14.4`
- **Config Location**: `pubspec.yaml` under `flutter_launcher_icons:` section

### Platform-Specific Icons

After running the icon generator, platform-specific icons are created:

- **Android**: `android/app/src/main/res/mipmap-*` directories
- **iOS**: `ios/Runner/Assets.xcassets/AppIcon.appiconset/`
- **macOS**: `macos/Runner/Assets.xcassets/AppIcon.appiconset/` (various sizes: 16, 32, 64, 128, 256, 512, 1024)
- **Windows**: `windows/runner/resources/app_icon.ico`
- **Web**: Generated web favicon files

### Using the App Icon in UI

The app icon can be used in widgets via `Image.asset`:

```dart
// MainScreen AppBar example
Image.asset('assets/icon.png', width: 44, height: 44)
```

### Regenerating Icons

After modifying the source icon (`assets/icon.png`), regenerate platform-specific icons:

```bash
flutter pub run flutter_launcher_icons
```

### Asset Declaration

Ensure the source icon is declared in `pubspec.yaml`:

```yaml
flutter:
  assets:
    - assets/icon.png
```

## 🔌 Import & Path Rules

- **Internal Feature Imports**: Use **Relative paths** (e.g., `../../data/entities/vitamin.dart`) when importing files within the same feature module.
- **Cross-Feature Imports**: Use **Package paths** (e.g., `package:personal_assistant_app/core/routes/app_routes.dart`) when importing from `core`, `services`, or other features.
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
- Hot Reload: Press `r` in terminal
- Hot Restart: Press `R` in terminal
