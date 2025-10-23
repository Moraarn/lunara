import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lunara/features/risk_assessment/providers/risk_assessment_provider.dart';
import 'package:lunara/features/profile/providers/user_profile_provider.dart';
import 'package:lunara/core/widgets/health_summary_card.dart';

class RiskAssessmentScreen extends ConsumerWidget {
  const RiskAssessmentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userProfile = ref.watch(userProfileProvider);
    final riskAssessment = ref.watch(latestRiskAssessmentProvider);
    final isLoading = ref.watch(riskAssessmentLoadingProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Risk Assessment'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _generateNewAssessment(context, ref, userProfile),
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Text(
                    'Your Health Insights',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'AI-powered analysis of your symptoms and health patterns',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  if (riskAssessment != null) ...[
                    // Health Summary Card
                    HealthSummaryCard(riskAssessment: riskAssessment),
                    const SizedBox(height: 24),
                    
                    // Detailed Risk Breakdown
                    _buildDetailedRiskBreakdown(context, riskAssessment),
                    const SizedBox(height: 24),
                    
                    // Recommendations
                    _buildRecommendations(context, riskAssessment),
                    const SizedBox(height: 24),
                    
                    // Risk Factors
                    _buildRiskFactors(context, riskAssessment),
                  ] else ...[
                    // Empty State
                    _buildEmptyState(context),
                  ],
                  
                  const SizedBox(height: 24),
                  
                  // Generate New Assessment Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _generateNewAssessment(context, ref, userProfile),
                      icon: const Icon(Icons.analytics),
                      label: const Text('Generate New Assessment'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildDetailedRiskBreakdown(BuildContext context, riskAssessment) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Detailed Risk Breakdown',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            
            _buildRiskProgressBar(
              context,
              'PCOS Risk',
              riskAssessment.pcosRisk,
              riskAssessment.pcosRiskLevel,
            ),
            const SizedBox(height: 16),
            
            _buildRiskProgressBar(
              context,
              'Endometriosis Risk',
              riskAssessment.endometriosisRisk,
              riskAssessment.endometriosisRiskLevel,
            ),
            const SizedBox(height: 16),
            
            _buildRiskProgressBar(
              context,
              'Ovarian Cyst Risk',
              riskAssessment.ovarianCystRisk,
              riskAssessment.ovarianCystRiskLevel,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRiskProgressBar(
    BuildContext context,
    String title,
    double risk,
    String level,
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              '${(risk * 100).toInt()}%',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: riskColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: risk,
          backgroundColor: riskColor.withOpacity(0.2),
          valueColor: AlwaysStoppedAnimation<Color>(riskColor),
        ),
        const SizedBox(height: 4),
        Text(
          level,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: riskColor,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildRecommendations(BuildContext context, riskAssessment) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.lightbulb_outline,
                  color: Theme.of(context).colorScheme.primary,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'Recommendations',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...riskAssessment.recommendations.map((recommendation) => 
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      size: 20,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        recommendation,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRiskFactors(BuildContext context, riskAssessment) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.warning_outlined,
                  color: Theme.of(context).colorScheme.error,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'Identified Risk Factors',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (riskAssessment.riskFactors.isEmpty) ...[
              Text(
                'No significant risk factors identified based on current data.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                ),
              ),
            ] else ...[
              ...riskAssessment.riskFactors.map((factor) => 
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.circle,
                        size: 8,
                        color: Theme.of(context).colorScheme.error,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          factor,
                          style: Theme.of(context).textTheme.bodyMedium,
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

  Widget _buildEmptyState(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          children: [
            Icon(
              Icons.analytics_outlined,
              size: 64,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.6),
            ),
            const SizedBox(height: 16),
            Text(
              'No Assessment Available',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Generate your first AI-powered health assessment to get personalized insights.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _generateNewAssessment(BuildContext context, WidgetRef ref, userProfile) {
    if (userProfile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete your profile first'),
        ),
      );
      return;
    }

    ref.read(riskAssessmentProvider.notifier).generateAssessment(
      symptoms: userProfile.symptoms,
      conditions: userProfile.conditions,
      age: userProfile.age,
      cycleLength: userProfile.averageCycleLength,
      periodLength: userProfile.averagePeriodLength,
    );
  }
}

final riskAssessmentLoadingProvider = StateProvider<bool>((ref) => false);
