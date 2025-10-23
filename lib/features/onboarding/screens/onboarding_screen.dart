import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: "Welcome to Lunara",
      subtitle: "Your AI-powered companion for women's health and early detection",
      description: "Track your cycles, monitor symptoms, and get personalized insights for PCOS, ovarian cysts, and endometriosis.",
      animationPath: "assets/animations/welcome.json",
    ),
    OnboardingPage(
      title: "Smart Cycle Tracking",
      subtitle: "Never miss important patterns",
      description: "Log your menstrual cycles, symptoms, and lifestyle factors with our intuitive calendar interface.",
      animationPath: "assets/animations/cycle_tracking.json",
    ),
    OnboardingPage(
      title: "AI Risk Assessment",
      subtitle: "Early detection made simple",
      description: "Our AI analyzes your symptoms and provides personalized risk assessments for better health outcomes.",
      animationPath: "assets/animations/ai_assessment.json",
    ),
    OnboardingPage(
      title: "Learn & Connect",
      subtitle: "Education and community support",
      description: "Access expert articles, connect with healthcare providers, and join supportive communities.",
      animationPath: "assets/animations/community.json",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return _buildPage(_pages[index]);
                },
              ),
            ),
            _buildBottomSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingPage page) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Animation placeholder (you can replace with actual Lottie files)
          Container(
            height: 300,
            width: 300,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(150),
            ),
            child: Icon(
              _getPageIcon(page.title),
              size: 120,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: 40),
          Text(
            page.title,
            style: Theme.of(context).textTheme.displaySmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            page.subtitle,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Text(
            page.description,
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  IconData _getPageIcon(String title) {
    switch (title) {
      case "Welcome to Lunara":
        return Icons.favorite;
      case "Smart Cycle Tracking":
        return Icons.calendar_today;
      case "AI Risk Assessment":
        return Icons.analytics;
      case "Learn & Connect":
        return Icons.school;
      default:
        return Icons.favorite;
    }
  }

  Widget _buildBottomSection() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          // Page indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _pages.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                height: 8,
                width: _currentPage == index ? 24 : 8,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.primary.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          // Navigation buttons
          Row(
            children: [
              if (_currentPage > 0)
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      _pageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: const Text('Previous'),
                  ),
                ),
              if (_currentPage > 0) const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    if (_currentPage < _pages.length - 1) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      context.go('/profile-setup');
                    }
                  },
                  child: Text(
                    _currentPage < _pages.length - 1 ? 'Next' : 'Get Started',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Skip button
          if (_currentPage < _pages.length - 1)
            TextButton(
              onPressed: () => context.go('/profile-setup'),
              child: const Text('Skip Introduction'),
            ),
        ],
      ),
    );
  }
}

class OnboardingPage {
  final String title;
  final String subtitle;
  final String description;
  final String animationPath;

  OnboardingPage({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.animationPath,
  });
}
