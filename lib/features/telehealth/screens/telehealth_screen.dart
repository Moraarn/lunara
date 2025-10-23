import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class TelehealthScreen extends StatelessWidget {
  const TelehealthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Telehealth & Community'),
        actions: [
          IconButton(
            icon: const Icon(Icons.chat),
            onPressed: () => _openWhatsApp(context),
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
              'Connect with Healthcare Providers',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Find nearby gynecologists, book consultations, and connect with verified healthcare providers.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 24),
            
            // Quick Actions
            _buildQuickActions(context),
            const SizedBox(height: 24),
            
            // Healthcare Providers
            _buildHealthcareProviders(context),
            const SizedBox(height: 24),
            
            // Community Support
            _buildCommunitySupport(context),
            const SizedBox(height: 24),
            
            // Emergency Resources
            _buildEmergencyResources(context),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                context,
                'Book Consultation',
                'Schedule with a gynecologist',
                Icons.calendar_today,
                Theme.of(context).colorScheme.primary,
                () => _bookConsultation(context),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildActionCard(
                context,
                'Find Nearby',
                'Locate healthcare providers',
                Icons.location_on,
                Theme.of(context).colorScheme.secondary,
                () => _findNearbyProviders(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                context,
                'WhatsApp Support',
                'Chat with our support team',
                Icons.chat,
                Colors.green,
                () => _openWhatsApp(context),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildActionCard(
                context,
                'Emergency',
                'Get immediate help',
                Icons.emergency,
                Theme.of(context).colorScheme.error,
                () => _showEmergencyOptions(context),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: color,
              size: 32,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: color,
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
    );
  }

  Widget _buildHealthcareProviders(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Verified Healthcare Providers',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        
        _buildProviderCard(
          context,
          'Dr. Sarah Johnson',
          'Gynecologist & Reproductive Health Specialist',
          '4.9 ⭐ • 2.3 km away',
          'Available today',
          Icons.person,
          () => _contactProvider(context, 'Dr. Sarah Johnson'),
        ),
        const SizedBox(height: 12),
        
        _buildProviderCard(
          context,
          'Dr. Maria Rodriguez',
          'Endocrinologist & PCOS Specialist',
          '4.8 ⭐ • 1.8 km away',
          'Available tomorrow',
          Icons.person,
          () => _contactProvider(context, 'Dr. Maria Rodriguez'),
        ),
        const SizedBox(height: 12),
        
        _buildProviderCard(
          context,
          'Dr. Jennifer Chen',
          'Fertility Specialist & Reproductive Medicine',
          '4.9 ⭐ • 3.1 km away',
          'Available next week',
          Icons.person,
          () => _contactProvider(context, 'Dr. Jennifer Chen'),
        ),
      ],
    );
  }

  Widget _buildProviderCard(
    BuildContext context,
    String name,
    String specialty,
    String rating,
    String availability,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                child: Icon(
                  icon,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      specialty,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      rating,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    availability,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.green,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCommunitySupport(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Community Support Groups',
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
                _buildSupportGroupItem(
                  context,
                  'PCOS Warriors',
                  'Support group for PCOS patients',
                  '2.5k members',
                  Icons.people,
                  () => _joinSupportGroup(context, 'PCOS Warriors'),
                ),
                const Divider(),
                _buildSupportGroupItem(
                  context,
                  'Endometriosis Support',
                  'Community for endometriosis patients',
                  '1.8k members',
                  Icons.favorite,
                  () => _joinSupportGroup(context, 'Endometriosis Support'),
                ),
                const Divider(),
                _buildSupportGroupItem(
                  context,
                  'Fertility Journey',
                  'Support for those trying to conceive',
                  '3.2k members',
                  Icons.child_care,
                  () => _joinSupportGroup(context, 'Fertility Journey'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSupportGroupItem(
    BuildContext context,
    String name,
    String description,
    String memberCount,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(
              icon,
              color: Theme.of(context).colorScheme.primary,
              size: 24,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            Text(
              memberCount,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmergencyResources(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Emergency Resources',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        
        _buildEmergencyCard(
          context,
          'Emergency Hotline',
          'Call 911 for immediate medical emergencies',
          Icons.emergency,
          Colors.red,
          () => _callEmergency(context),
        ),
        const SizedBox(height: 12),
        
        _buildEmergencyCard(
          context,
          'Crisis Text Line',
          'Text HOME to 741741 for crisis support',
          Icons.message,
          Colors.blue,
          () => _openCrisisTextLine(context),
        ),
        const SizedBox(height: 12),
        
        _buildEmergencyCard(
          context,
          'National Suicide Prevention Lifeline',
          'Call 988 for 24/7 crisis support',
          Icons.phone,
          Colors.green,
          () => _callSuicidePrevention(context),
        ),
      ],
    );
  }

  Widget _buildEmergencyCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Card(
        color: color.withOpacity(0.05),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(
                icon,
                color: color,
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
                        color: color,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Action methods
  void _bookConsultation(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Booking consultation...')),
    );
  }

  void _findNearbyProviders(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Finding nearby providers...')),
    );
  }

  void _openWhatsApp(BuildContext context) async {
    const url = 'https://wa.me/1234567890';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open WhatsApp')),
      );
    }
  }

  void _showEmergencyOptions(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Emergency Options'),
        content: const Text('Choose an emergency option:'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _callEmergency(context);
            },
            child: const Text('Call 911'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _openCrisisTextLine(context);
            },
            child: const Text('Crisis Text Line'),
          ),
        ],
      ),
    );
  }

  void _contactProvider(BuildContext context, String providerName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Contacting $providerName...')),
    );
  }

  void _joinSupportGroup(BuildContext context, String groupName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Joining $groupName...')),
    );
  }

  void _callEmergency(BuildContext context) async {
    const url = 'tel:911';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  void _openCrisisTextLine(BuildContext context) async {
    const url = 'sms:741741';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  void _callSuicidePrevention(BuildContext context) async {
    const url = 'tel:988';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }
}
