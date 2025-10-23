import 'package:flutter/material.dart';
import 'package:lunara/features/risk_assessment/models/risk_assessment.dart';

class HealthSummaryCard extends StatelessWidget {
  final RiskAssessment riskAssessment;

  const HealthSummaryCard({
    super.key,
    required this.riskAssessment,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.health_and_safety,
                  color: Theme.of(context).colorScheme.primary,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'Your Health Summary',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Risk Levels
            _buildRiskItem(
              context,
              'PCOS Risk',
              riskAssessment.pcosRiskLevel,
              riskAssessment.pcosRisk,
            ),
            const SizedBox(height: 12),
            
            _buildRiskItem(
              context,
              'Endometriosis Risk',
              riskAssessment.endometriosisRiskLevel,
              riskAssessment.endometriosisRisk,
            ),
            const SizedBox(height: 12),
            
            _buildRiskItem(
              context,
              'Ovarian Cyst Risk',
              riskAssessment.ovarianCystRiskLevel,
              riskAssessment.ovarianCystRisk,
            ),
            const SizedBox(height: 16),
            
            // Summary
            if (riskAssessment.summary.isNotEmpty) ...[
              Text(
                'Summary',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                riskAssessment.summary,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
            
            const SizedBox(height: 16),
            
            // Recommendations
            if (riskAssessment.recommendations.isNotEmpty) ...[
              Text(
                'Recommendations',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              ...riskAssessment.recommendations.take(3).map((recommendation) => 
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        size: 16,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          recommendation,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildRiskItem(
    BuildContext context,
    String title,
    String level,
    double risk,
  ) {
    Color riskColor;
    switch (level.toLowerCase()) {
      case 'high':
        riskColor = Theme.of(context).colorScheme.error;
        break;
      case 'medium':
        riskColor = Colors.orange;
        break;
      default:
        riskColor = Colors.green;
    }

    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: riskColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: riskColor.withOpacity(0.3)),
          ),
          child: Text(
            level,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: riskColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${(risk * 100).toInt()}%',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
      ],
    );
  }
}
