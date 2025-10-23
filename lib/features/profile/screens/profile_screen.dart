import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lunara/features/profile/providers/user_profile_provider.dart';
import 'package:lunara/features/profile/models/user_profile.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userProfile = ref.watch(userProfileProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _editProfile(context),
          ),
        ],
      ),
      body: userProfile == null
          ? _buildEmptyState(context)
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Header
                  _buildProfileHeader(context, userProfile),
                  const SizedBox(height: 24),
                  
                  // Health Information
                  _buildHealthInformation(context, userProfile),
                  const SizedBox(height: 24),
                  
                  // Settings
                  _buildSettings(context),
                  const SizedBox(height: 24),
                  
                  // Logout
                  _buildLogoutButton(context, ref),
                ],
              ),
            ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.person_outline,
            size: 64,
            color: Theme.of(context).colorScheme.primary.withOpacity(0.6),
          ),
          const SizedBox(height: 16),
          Text(
            'No Profile Found',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Please complete your profile setup',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => context.go('/profile-setup'),
            child: const Text('Complete Profile Setup'),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, UserProfile profile) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              child: Text(
                profile.name.isNotEmpty ? profile.name[0].toUpperCase() : 'U',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              profile.name,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Age: ${profile.age} years',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatItem(context, 'Cycles Tracked', '12'),
                _buildStatItem(context, 'Symptoms Logged', '45'),
                _buildStatItem(context, 'Days Active', '30'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildHealthInformation(BuildContext context, UserProfile profile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Health Information',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildInfoRow(context, 'Cycle Length', '${profile.averageCycleLength} days'),
                const Divider(),
                _buildInfoRow(context, 'Period Length', '${profile.averagePeriodLength} days'),
                if (profile.lastPeriodDate != null) ...[
                  const Divider(),
                  _buildInfoRow(
                    context,
                    'Last Period',
                    '${profile.lastPeriodDate!.day}/${profile.lastPeriodDate!.month}/${profile.lastPeriodDate!.year}',
                  ),
                ],
                const Divider(),
                _buildInfoRow(context, 'Reproductive Goal', _getReproductiveGoalLabel(profile.reproductiveGoal)),
              ],
            ),
          ),
        ),
        
        if (profile.conditions.isNotEmpty) ...[
          const SizedBox(height: 16),
          _buildConditionsCard(context, profile.conditions),
        ],
        
        if (profile.symptoms.isNotEmpty) ...[
          const SizedBox(height: 16),
          _buildSymptomsCard(context, profile.symptoms),
        ],
      ],
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConditionsCard(BuildContext context, List<String> conditions) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Health Conditions',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: conditions.map((condition) => Chip(
                label: Text(_getConditionLabel(condition)),
                backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                labelStyle: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                ),
              )).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSymptomsCard(BuildContext context, List<String> symptoms) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Current Symptoms',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: symptoms.map((symptom) => Chip(
                label: Text(_getSymptomLabel(symptom)),
                backgroundColor: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                labelStyle: TextStyle(
                  color: Theme.of(context).colorScheme.secondary,
                ),
              )).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettings(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Settings',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        
        Card(
          child: Column(
            children: [
              _buildSettingsItem(
                context,
                'Notifications',
                'Manage your notification preferences',
                Icons.notifications_outlined,
                () => _openNotifications(context),
              ),
              const Divider(),
              _buildSettingsItem(
                context,
                'Privacy & Security',
                'Control your data and privacy settings',
                Icons.security_outlined,
                () => _openPrivacySettings(context),
              ),
              const Divider(),
              _buildSettingsItem(
                context,
                'Data Export',
                'Export your health data',
                Icons.download_outlined,
                () => _exportData(context),
              ),
              const Divider(),
              _buildSettingsItem(
                context,
                'Help & Support',
                'Get help and contact support',
                Icons.help_outline,
                () => _openHelp(context),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsItem(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(
              icon,
              color: Theme.of(context).colorScheme.primary,
              size: 24,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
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
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context, WidgetRef ref) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () => _logout(context, ref),
        icon: const Icon(Icons.logout),
        label: const Text('Logout'),
        style: OutlinedButton.styleFrom(
          foregroundColor: Theme.of(context).colorScheme.error,
          side: BorderSide(color: Theme.of(context).colorScheme.error),
        ),
      ),
    );
  }

  void _editProfile(BuildContext context) {
    context.go('/profile-setup');
  }

  void _openNotifications(BuildContext context) {
    context.go('/notifications');
  }

  void _openPrivacySettings(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Privacy settings coming soon!')),
    );
  }

  void _exportData(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Data export coming soon!')),
    );
  }

  void _openHelp(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Help & support coming soon!')),
    );
  }

  void _logout(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              ref.read(userProfileProvider.notifier).clearProfile();
              Navigator.pop(context);
              context.go('/onboarding');
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  String _getReproductiveGoalLabel(String goal) {
    switch (goal) {
      case 'tracking':
        return 'Just tracking my health';
      case 'trying_to_conceive':
        return 'Trying to conceive';
      case 'preventing_pregnancy':
        return 'Preventing pregnancy';
      case 'managing_conditions':
        return 'Managing health conditions';
      case 'general_health':
        return 'General health monitoring';
      default:
        return goal;
    }
  }

  String _getConditionLabel(String condition) {
    switch (condition) {
      case 'pcos':
        return 'PCOS';
      case 'endometriosis':
        return 'Endometriosis';
      case 'ovarian_cysts':
        return 'Ovarian Cysts';
      case 'fibroids':
        return 'Fibroids';
      case 'thyroid_issues':
        return 'Thyroid Issues';
      case 'diabetes':
        return 'Diabetes';
      case 'insulin_resistance':
        return 'Insulin Resistance';
      default:
        return condition;
    }
  }

  String _getSymptomLabel(String symptom) {
    switch (symptom) {
      case 'irregular_periods':
        return 'Irregular Periods';
      case 'heavy_bleeding':
        return 'Heavy Bleeding';
      case 'painful_cramps':
        return 'Painful Cramps';
      case 'mood_swings':
        return 'Mood Swings';
      case 'fatigue':
        return 'Fatigue';
      case 'acne':
        return 'Acne';
      case 'hair_growth':
        return 'Hair Growth';
      case 'weight_gain':
        return 'Weight Gain';
      case 'insulin_resistance':
        return 'Insulin Resistance';
      case 'sleep_issues':
        return 'Sleep Issues';
      default:
        return symptom;
    }
  }
}
