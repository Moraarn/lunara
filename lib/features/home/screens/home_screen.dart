import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lunara/features/profile/providers/user_profile_provider.dart';
import 'package:lunara/features/risk_assessment/providers/risk_assessment_provider.dart';
import 'package:lunara/core/widgets/health_summary_card.dart';
import 'package:lunara/core/widgets/quick_action_card.dart';
import 'package:lunara/core/widgets/cycle_status_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userProfile = ref.watch(userProfileProvider);
    final riskAssessment = ref.watch(latestRiskAssessmentProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          userProfile != null ? 'Welcome back, ${userProfile.name.split(' ').first}' : 'Welcome to Lunara',
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => context.go('/notifications'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Health Summary Card
            if (riskAssessment != null) ...[
              HealthSummaryCard(riskAssessment: riskAssessment),
              const SizedBox(height: 24),
            ],
            
            // Cycle Status Card
            CycleStatusCard(userProfile: userProfile),
            const SizedBox(height: 24),
            
            // Quick Actions
            Text(
              'Quick Actions',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: QuickActionCard(
                    title: 'Track Cycle',
                    subtitle: 'Log your symptoms',
                    icon: Icons.calendar_today,
                    color: Theme.of(context).colorScheme.primary,
                    onTap: () => context.go('/cycle-tracker'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: QuickActionCard(
                    title: 'Risk Insight',
                    subtitle: 'View your health summary',
                    icon: Icons.analytics,
                    color: Theme.of(context).colorScheme.secondary,
                    onTap: () => context.go('/risk-assessment'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: QuickActionCard(
                    title: 'Learn & Connect',
                    subtitle: 'Education and community',
                    icon: Icons.school,
                    color: Theme.of(context).colorScheme.tertiary,
                    onTap: () => context.go('/education'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: QuickActionCard(
                    title: 'Telehealth',
                    subtitle: 'Connect with doctors',
                    icon: Icons.medical_services,
                    color: Theme.of(context).colorScheme.error,
                    onTap: () => context.go('/telehealth'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Recent Activity
            Text(
              'Recent Activity',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            
            _buildRecentActivity(context),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivity(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildActivityItem(
              context,
              Icons.track_changes,
              'Symptom logged',
              'Cramps and mood changes',
              '2 hours ago',
            ),
            const Divider(),
            _buildActivityItem(
              context,
              Icons.analytics,
              'Risk assessment updated',
              'PCOS risk: Medium',
              '1 day ago',
            ),
            const Divider(),
            _buildActivityItem(
              context,
              Icons.school,
              'Article read',
              'Understanding PCOS symptoms',
              '3 days ago',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityItem(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    String time,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: Theme.of(context).colorScheme.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }
}
