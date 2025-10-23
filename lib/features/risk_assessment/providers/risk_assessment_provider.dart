import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lunara/features/risk_assessment/models/risk_assessment.dart';
import 'package:lunara/core/services/database_service.dart';

final riskAssessmentProvider = StateNotifierProvider<RiskAssessmentNotifier, List<RiskAssessment>>((ref) {
  return RiskAssessmentNotifier();
});

final latestRiskAssessmentProvider = Provider<RiskAssessment?>((ref) {
  final assessments = ref.watch(riskAssessmentProvider);
  if (assessments.isEmpty) return null;
  
  assessments.sort((a, b) => b.date.compareTo(a.date));
  return assessments.first;
});

class RiskAssessmentNotifier extends StateNotifier<List<RiskAssessment>> {
  RiskAssessmentNotifier() : super([]) {
    _loadAssessments();
  }

  void _loadAssessments() {
    state = DatabaseService.getAllRiskAssessments();
  }

  Future<void> generateAssessment({
    required List<String> symptoms,
    required List<String> conditions,
    required int age,
    required int cycleLength,
    required int periodLength,
  }) async {
    // Mock AI risk assessment calculation
    final assessment = _calculateRiskAssessment(
      symptoms: symptoms,
      conditions: conditions,
      age: age,
      cycleLength: cycleLength,
      periodLength: periodLength,
    );

    await DatabaseService.saveRiskAssessment(assessment);
    _loadAssessments();
  }

  RiskAssessment _calculateRiskAssessment({
    required List<String> symptoms,
    required List<String> conditions,
    required int age,
    required int cycleLength,
    required int periodLength,
  }) {
    // Mock risk calculation algorithm
    double pcosRisk = 0.0;
    double endometriosisRisk = 0.0;
    double ovarianCystRisk = 0.0;
    List<String> riskFactors = [];
    List<String> recommendations = [];

    // PCOS Risk Calculation
    if (conditions.contains('pcos')) {
      pcosRisk = 0.9;
      riskFactors.add('Diagnosed with PCOS');
    } else {
      if (symptoms.contains('irregular_periods')) pcosRisk += 0.3;
      if (symptoms.contains('acne')) pcosRisk += 0.2;
      if (symptoms.contains('hair_growth')) pcosRisk += 0.3;
      if (symptoms.contains('weight_gain')) pcosRisk += 0.2;
      if (symptoms.contains('insulin_resistance')) pcosRisk += 0.4;
      if (cycleLength > 35 || cycleLength < 21) pcosRisk += 0.3;
    }

    // Endometriosis Risk Calculation
    if (conditions.contains('endometriosis')) {
      endometriosisRisk = 0.9;
      riskFactors.add('Diagnosed with endometriosis');
    } else {
      if (symptoms.contains('painful_cramps')) endometriosisRisk += 0.4;
      if (symptoms.contains('heavy_bleeding')) endometriosisRisk += 0.3;
      if (symptoms.contains('fatigue')) endometriosisRisk += 0.2;
      if (periodLength > 7) endometriosisRisk += 0.2;
    }

    // Ovarian Cyst Risk Calculation
    if (conditions.contains('ovarian_cysts')) {
      ovarianCystRisk = 0.9;
      riskFactors.add('History of ovarian cysts');
    } else {
      if (symptoms.contains('painful_cramps')) ovarianCystRisk += 0.3;
      if (symptoms.contains('irregular_periods')) ovarianCystRisk += 0.2;
      if (age > 35) ovarianCystRisk += 0.2;
    }

    // Generate recommendations based on risk levels
    if (pcosRisk > 0.6) {
      recommendations.add('Consider consulting an endocrinologist for PCOS evaluation');
      recommendations.add('Monitor blood sugar levels regularly');
    }
    if (endometriosisRisk > 0.6) {
      recommendations.add('Schedule a consultation with a gynecologist');
      recommendations.add('Consider pelvic ultrasound for evaluation');
    }
    if (ovarianCystRisk > 0.6) {
      recommendations.add('Regular pelvic exams and ultrasounds recommended');
    }
    if (recommendations.isEmpty) {
      recommendations.add('Continue monitoring your symptoms');
      recommendations.add('Maintain regular check-ups with your healthcare provider');
    }

    // Generate summary
    String summary = _generateSummary(pcosRisk, endometriosisRisk, ovarianCystRisk);

    return RiskAssessment(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      date: DateTime.now(),
      pcosRisk: pcosRisk.clamp(0.0, 1.0),
      endometriosisRisk: endometriosisRisk.clamp(0.0, 1.0),
      ovarianCystRisk: ovarianCystRisk.clamp(0.0, 1.0),
      riskFactors: riskFactors,
      recommendations: recommendations,
      overallRisk: _getOverallRiskLevel([pcosRisk, endometriosisRisk, ovarianCystRisk]),
      summary: summary,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  String _generateSummary(double pcosRisk, double endometriosisRisk, double ovarianCystRisk) {
    final maxRisk = [pcosRisk, endometriosisRisk, ovarianCystRisk].reduce((a, b) => a > b ? a : b);
    
    if (maxRisk < 0.3) {
      return 'Your current risk levels are low. Continue monitoring your symptoms and maintain regular healthcare check-ups.';
    } else if (maxRisk < 0.6) {
      return 'You have moderate risk factors. Consider discussing your symptoms with a healthcare provider for further evaluation.';
    } else {
      return 'You have elevated risk factors that warrant medical attention. Please consult with a healthcare provider for proper evaluation and management.';
    }
  }

  String _getOverallRiskLevel(List<double> risks) {
    final maxRisk = risks.reduce((a, b) => a > b ? a : b);
    if (maxRisk < 0.3) return 'low';
    if (maxRisk < 0.6) return 'medium';
    return 'high';
  }
}
