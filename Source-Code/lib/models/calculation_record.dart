class CalculationRecord {
  const CalculationRecord({
    required this.id,
    required this.label,
    required this.roofAreaSqM,
    required this.rainfallMm,
    required this.roofType,
    required this.runoffCoefficient,
    required this.harvestedLiters,
    required this.recommendedTankLiters,
    required this.createdAt,
  });

  final String id;
  final String label;
  final double roofAreaSqM;
  final double rainfallMm;
  final String roofType;
  final double runoffCoefficient;
  final double harvestedLiters;
  final double recommendedTankLiters;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'label': label,
        'roofAreaSqM': roofAreaSqM,
        'rainfallMm': rainfallMm,
        'roofType': roofType,
        'runoffCoefficient': runoffCoefficient,
        'harvestedLiters': harvestedLiters,
        'recommendedTankLiters': recommendedTankLiters,
        'createdAt': createdAt.toIso8601String(),
      };

  factory CalculationRecord.fromJson(Map<String, dynamic> json) {
    return CalculationRecord(
      id: json['id'] as String,
      label: json['label'] as String? ?? 'Calculation',
      roofAreaSqM: (json['roofAreaSqM'] as num).toDouble(),
      rainfallMm: (json['rainfallMm'] as num).toDouble(),
      roofType: json['roofType'] as String? ?? 'Concrete / RCC',
      runoffCoefficient: (json['runoffCoefficient'] as num).toDouble(),
      harvestedLiters: (json['harvestedLiters'] as num).toDouble(),
      recommendedTankLiters: (json['recommendedTankLiters'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
