class RainwaterFormula {
  const RainwaterFormula._();

  /// Calculates annual harvestable rainwater in liters.
  ///
  /// Formula: `Area (m²) × Rainfall (mm) × Runoff Coefficient`
  /// (1 mm of rain over 1 m² equals 1 liter.)
  static double calculateHarvestedLiters({
    required double roofAreaSqM,
    required double rainfallMm,
    required double runoffCoefficient,
  }) {
    if (roofAreaSqM <= 0 || rainfallMm <= 0 || runoffCoefficient <= 0) {
      return 0;
    }
    return roofAreaSqM * rainfallMm * runoffCoefficient;
  }

  /// Suggests a practical tank capacity (rounded up to nearest 500 L)
  /// based on roughly 20% of annual harvested volume.
  static double recommendTankLiters(double annualHarvestedLiters) {
    if (annualHarvestedLiters <= 0) return 0;
    final raw = annualHarvestedLiters * 0.2;
    return (raw / 500).ceil() * 500;
  }
}
