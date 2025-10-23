import 'package:flutter/material.dart';
import 'package:lunara/core/services/notification_service.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _periodReminders = true;
  bool _symptomReminders = true;
  bool _medicalReminders = true;
  bool _educationalContent = false;
  bool _communityUpdates = false;
  
  String _reminderTime = '09:00';
  int _reminderFrequency = 1; // days

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: _saveSettings,
            child: const Text('Save'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              'Notification Settings',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Customize your notification preferences to stay on top of your health journey.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 24),
            
            // Health Reminders
            _buildSectionTitle('Health Reminders'),
            _buildNotificationCard(
              context,
              'Period Tracking Reminders',
              'Get reminded to log your period and symptoms',
              Icons.calendar_today,
              _periodReminders,
              (value) => setState(() => _periodReminders = value),
            ),
            const SizedBox(height: 12),
            
            _buildNotificationCard(
              context,
              'Symptom Logging Reminders',
              'Daily reminders to track your symptoms',
              Icons.track_changes,
              _symptomReminders,
              (value) => setState(() => _symptomReminders = value),
            ),
            const SizedBox(height: 12),
            
            _buildNotificationCard(
              context,
              'Medical Follow-up Reminders',
              'Reminders for appointments and check-ups',
              Icons.medical_services,
              _medicalReminders,
              (value) => setState(() => _medicalReminders = value),
            ),
            const SizedBox(height: 24),
            
            // Content & Community
            _buildSectionTitle('Content & Community'),
            _buildNotificationCard(
              context,
              'Educational Content',
              'Get notified about new articles and videos',
              Icons.school,
              _educationalContent,
              (value) => setState(() => _educationalContent = value),
            ),
            const SizedBox(height: 12),
            
            _buildNotificationCard(
              context,
              'Community Updates',
              'Updates from support groups and community',
              Icons.people,
              _communityUpdates,
              (value) => setState(() => _communityUpdates = value),
            ),
            const SizedBox(height: 24),
            
            // Reminder Settings
            _buildReminderSettings(context),
            const SizedBox(height: 24),
            
            // Test Notifications
            _buildTestNotifications(context),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildNotificationCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    bool value,
    Function(bool) onChanged,
  ) {
    return Card(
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
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: value,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReminderSettings(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Reminder Settings',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            
            // Reminder Time
            InkWell(
              onTap: () => _selectReminderTime(context),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      color: Theme.of(context).colorScheme.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Reminder Time',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                          Text(
                            _reminderTime,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_drop_down,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // Reminder Frequency
            Text(
              'Reminder Frequency: Every $_reminderFrequency day${_reminderFrequency > 1 ? 's' : ''}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            Slider(
              value: _reminderFrequency.toDouble(),
              min: 1,
              max: 7,
              divisions: 6,
              onChanged: (value) => setState(() => _reminderFrequency = value.round()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTestNotifications(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Test Notifications',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Send a test notification to verify your settings are working correctly.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _sendTestNotification,
                icon: const Icon(Icons.notifications),
                label: const Text('Send Test Notification'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectReminderTime(BuildContext context) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: int.parse(_reminderTime.split(':')[0]),
        minute: int.parse(_reminderTime.split(':')[1]),
      ),
    );
    
    if (time != null) {
      setState(() {
        _reminderTime = '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
      });
    }
  }

  void _sendTestNotification() async {
    try {
      await NotificationService.schedulePeriodReminder(
        id: 999,
        title: 'Test Notification',
        body: 'This is a test notification from Lunara',
        scheduledDate: DateTime.now().add(const Duration(seconds: 5)),
      );
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Test notification scheduled!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _saveSettings() {
    // Save notification settings to local storage
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Notification settings saved!'),
        backgroundColor: Colors.green,
      ),
    );
  }
}
