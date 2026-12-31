class AppConstants {
  const AppConstants._();

  static const String appName = 'Matchiva';
  static const String historyStorageKey = 'rainwater_calculation_history_v1';

  /// Standard runoff coefficients by roof material.
  static const Map<String, double> runoffCoefficients = {
    'Metal / Tin': 0.90,
    'Concrete / RCC': 0.85,
    'Clay Tile': 0.75,
    'Asphalt Shingle': 0.80,
    'Green / Garden Roof': 0.50,
  };

  static const double defaultRoofAreaSqM = 100.0;
  static const double defaultRainfallMm = 800.0;
  static const double defaultCoefficient = 0.85;
}
