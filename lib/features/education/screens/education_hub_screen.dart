import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class EducationHubScreen extends StatelessWidget {
  const EducationHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Learn & Connect'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Implement search functionality
            },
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
              'Educational Hub',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Learn about women\'s health, connect with experts, and join supportive communities.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 24),
            
            // Quick Access Cards
            _buildQuickAccessCards(context),
            const SizedBox(height: 24),
            
            // Educational Content
            _buildEducationalContent(context),
            const SizedBox(height: 24),
            
            // Community & Support
            _buildCommunitySection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAccessCards(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Access',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildQuickAccessCard(
                context,
                'Articles',
                'Read expert articles',
                Icons.article_outlined,
                Theme.of(context).colorScheme.primary,
                () => _navigateToArticles(context),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildQuickAccessCard(
                context,
                'Videos',
                'Watch educational videos',
                Icons.play_circle_outline,
                Theme.of(context).colorScheme.secondary,
                () => _navigateToVideos(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildQuickAccessCard(
                context,
                'Community',
                'Connect with others',
                Icons.people_outline,
                Theme.of(context).colorScheme.tertiary,
                () => _navigateToCommunity(context),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildQuickAccessCard(
                context,
                'Telehealth',
                'Book consultations',
                Icons.medical_services_outlined,
                Theme.of(context).colorScheme.error,
                () => context.go('/telehealth'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickAccessCard(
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

  Widget _buildEducationalContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Educational Content',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        
        _buildContentCard(
          context,
          'Understanding PCOS',
          'Learn about Polycystic Ovary Syndrome symptoms, causes, and management strategies.',
          Icons.health_and_safety,
          '5 min read',
          () => _navigateToArticle(context, 'Understanding PCOS'),
        ),
        const SizedBox(height: 12),
        
        _buildContentCard(
          context,
          'Endometriosis Guide',
          'Comprehensive guide to understanding endometriosis and its impact on daily life.',
          Icons.favorite,
          '7 min read',
          () => _navigateToArticle(context, 'Endometriosis Guide'),
        ),
        const SizedBox(height: 12),
        
        _buildContentCard(
          context,
          'Hormonal Balance',
          'Tips for maintaining hormonal balance through lifestyle and nutrition.',
          Icons.balance,
          '6 min read',
          () => _navigateToArticle(context, 'Hormonal Balance'),
        ),
        const SizedBox(height: 12),
        
        _buildContentCard(
          context,
          'Fertility Awareness',
          'Understanding your fertility cycle and natural family planning methods.',
          Icons.child_care,
          '8 min read',
          () => _navigateToArticle(context, 'Fertility Awareness'),
        ),
      ],
    );
  }

  Widget _buildContentCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    String duration,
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
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: Theme.of(context).colorScheme.primary,
                  size: 24,
                ),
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
                      description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      duration,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w500,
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
      ),
    );
  }

  Widget _buildCommunitySection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Community & Support',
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
                _buildCommunityItem(
                  context,
                  'PCOS Support Group',
                  'Connect with others managing PCOS',
                  Icons.people,
                  '2.5k members',
                ),
                const Divider(),
                _buildCommunityItem(
                  context,
                  'Endometriosis Warriors',
                  'Support group for endometriosis patients',
                  Icons.favorite,
                  '1.8k members',
                ),
                const Divider(),
                _buildCommunityItem(
                  context,
                  'Fertility Journey',
                  'Community for those trying to conceive',
                  Icons.child_care,
                  '3.2k members',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCommunityItem(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    String memberCount,
  ) {
    return Padding(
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
                  title,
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
    );
  }

  // Navigation methods
  void _navigateToArticles(BuildContext context) {
    // Implement articles navigation
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Articles section coming soon!')),
    );
  }

  void _navigateToVideos(BuildContext context) {
    // Implement videos navigation
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Videos section coming soon!')),
    );
  }

  void _navigateToCommunity(BuildContext context) {
    // Implement community navigation
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Community section coming soon!')),
    );
  }

  void _navigateToArticle(BuildContext context, String articleTitle) {
    // Implement article navigation
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Opening: $articleTitle')),
    );
  }
}
