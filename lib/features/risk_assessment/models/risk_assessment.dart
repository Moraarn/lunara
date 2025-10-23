import 'package:hive/hive.dart';

part 'risk_assessment.g.dart';

@HiveType(typeId: 3)
class RiskAssessment extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  DateTime date;

  @HiveField(2)
  double pcosRisk;

  @HiveField(3)
  double endometriosisRisk;

  @HiveField(4)
  double ovarianCystRisk;

  @HiveField(5)
  List<String> riskFactors;

  @HiveField(6)
  List<String> recommendations;

  @HiveField(7)
  String overallRisk;

  @HiveField(8)
  String summary;

  @HiveField(9)
  DateTime createdAt;

  @HiveField(10)
  DateTime updatedAt;

  RiskAssessment({
    required this.id,
    required this.date,
    required this.pcosRisk,
    required this.endometriosisRisk,
    required this.ovarianCystRisk,
    this.riskFactors = const [],
    this.recommendations = const [],
    this.overallRisk = 'low',
    this.summary = '',
    required this.createdAt,
    required this.updatedAt,
  });

  String get pcosRiskLevel {
    if (pcosRisk < 0.3) return 'Low';
    if (pcosRisk < 0.6) return 'Medium';
    return 'High';
  }

  String get endometriosisRiskLevel {
    if (endometriosisRisk < 0.3) return 'Low';
    if (endometriosisRisk < 0.6) return 'Medium';
    return 'High';
  }

  String get ovarianCystRiskLevel {
    if (ovarianCystRisk < 0.3) return 'Low';
    if (ovarianCystRisk < 0.6) return 'Medium';
    return 'High';
  }

  RiskAssessment copyWith({
    String? id,
    DateTime? date,
    double? pcosRisk,
    double? endometriosisRisk,
    double? ovarianCystRisk,
    List<String>? riskFactors,
    List<String>? recommendations,
    String? overallRisk,
    String? summary,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RiskAssessment(
      id: id ?? this.id,
      date: date ?? this.date,
      pcosRisk: pcosRisk ?? this.pcosRisk,
      endometriosisRisk: endometriosisRisk ?? this.endometriosisRisk,
      ovarianCystRisk: ovarianCystRisk ?? this.ovarianCystRisk,
      riskFactors: riskFactors ?? this.riskFactors,
      recommendations: recommendations ?? this.recommendations,
      overallRisk: overallRisk ?? this.overallRisk,
      summary: summary ?? this.summary,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
