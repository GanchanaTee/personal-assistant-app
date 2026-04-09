abstract class AppRoutes {
  static const String home = '/home';
  static const String health = '/health';
  static const String profile = '/profile';

  // Full path for navigation convenience
  static const String vitamins = '/health/vitamins';
  static const String addVitamin = '/health/vitamins/add';
}

// Nested structure for health child routes (used in router definition)
class HealthRoutes {
  static const String base = AppRoutes.health;
  static const String vitamins = 'vitamins'; // Relative path
  static const String addVitamin = 'add'; // Relative path
}
