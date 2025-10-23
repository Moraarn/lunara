import 'package:flutter/material.dart';
import 'package:lunara/features/profile/models/user_profile.dart';

class CycleStatusCard extends StatelessWidget {
  final UserProfile? userProfile;

  const CycleStatusCard({
    super.key,
    this.userProfile,
  });

  @override
  Widget build(BuildContext context) {
    if (userProfile == null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Icon(
                Icons.person_add,
                size: 48,
                color: Theme.of(context).colorScheme.primary.withOpacity(0.6),
              ),
              const SizedBox(height: 16),
              Text(
                'Complete your profile to get started',
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Set up your menstrual cycle tracking to receive personalized insights.',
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

    final daysSinceLastPeriod = userProfile!.lastPeriodDate != null
        ? DateTime.now().difference(userProfile!.lastPeriodDate!).inDays
        : null;

    final cyclePhase = _getCyclePhase(daysSinceLastPeriod, userProfile!.averageCycleLength);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.calendar_today,
                  color: Theme.of(context).colorScheme.primary,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'Cycle Status',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Current Phase
            _buildPhaseIndicator(context, cyclePhase),
            const SizedBox(height: 16),
            
            // Cycle Information
            Row(
              children: [
                Expanded(
                  child: _buildInfoItem(
                    context,
                    'Cycle Length',
                    '${userProfile!.averageCycleLength} days',
                    Icons.schedule,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildInfoItem(
                    context,
                    'Period Length',
                    '${userProfile!.averagePeriodLength} days',
                    Icons.timeline,
                  ),
                ),
              ],
            ),
            
            if (daysSinceLastPeriod != null) ...[
              const SizedBox(height: 16),
              _buildDaysSincePeriod(context, daysSinceLastPeriod),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPhaseIndicator(BuildContext context, CyclePhase phase) {
    Color phaseColor;
    String phaseText;
    IconData phaseIcon;

    switch (phase) {
      case CyclePhase.menstrual:
        phaseColor = Colors.red;
        phaseText = 'Menstrual Phase';
        phaseIcon = Icons.water_drop;
        break;
      case CyclePhase.follicular:
        phaseColor = Colors.green;
        phaseText = 'Follicular Phase';
        phaseIcon = Icons.eco;
        break;
      case CyclePhase.ovulation:
        phaseColor = Colors.orange;
        phaseText = 'Ovulation Phase';
        phaseIcon = Icons.favorite;
        break;
      case CyclePhase.luteal:
        phaseColor = Colors.purple;
        phaseText = 'Luteal Phase';
        phaseIcon = Icons.auto_awesome;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: phaseColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: phaseColor.withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          Icon(
            phaseIcon,
            color: phaseColor,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  phaseText,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: phaseColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  _getPhaseDescription(phase),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(BuildContext context, String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: Theme.of(context).colorScheme.primary,
            size: 20,
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDaysSincePeriod(BuildContext context, int days) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            Icons.calendar_today,
            color: Theme.of(context).colorScheme.primary,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            'Days since last period: $days',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  CyclePhase _getCyclePhase(int? daysSinceLastPeriod, int cycleLength) {
    if (daysSinceLastPeriod == null) return CyclePhase.follicular;
    
    final cycleDay = daysSinceLastPeriod % cycleLength;
    
    if (cycleDay <= 5) return CyclePhase.menstrual;
    if (cycleDay <= 13) return CyclePhase.follicular;
    if (cycleDay <= 16) return CyclePhase.ovulation;
    return CyclePhase.luteal;
  }

  String _getPhaseDescription(CyclePhase phase) {
    switch (phase) {
      case CyclePhase.menstrual:
        return 'Your period is active';
      case CyclePhase.follicular:
        return 'Follicles are developing';
      case CyclePhase.ovulation:
        return 'Egg is released';
      case CyclePhase.luteal:
        return 'Preparing for next cycle';
    }
  }
}

enum CyclePhase {
  menstrual,
  follicular,
  ovulation,
  luteal,
}
