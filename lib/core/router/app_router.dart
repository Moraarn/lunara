import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lunara/features/onboarding/screens/onboarding_screen.dart';
import 'package:lunara/features/onboarding/screens/profile_setup_screen.dart';
import 'package:lunara/features/home/screens/home_screen.dart';
import 'package:lunara/features/cycle_tracker/screens/cycle_tracker_screen.dart';
import 'package:lunara/features/cycle_tracker/screens/symptom_log_screen.dart';
import 'package:lunara/features/risk_assessment/screens/risk_assessment_screen.dart';
import 'package:lunara/features/education/screens/education_hub_screen.dart';
import 'package:lunara/features/telehealth/screens/telehealth_screen.dart';
import 'package:lunara/features/profile/screens/profile_screen.dart';
import 'package:lunara/features/notifications/screens/notifications_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/onboarding',
    routes: [
      // Onboarding Flow
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/profile-setup',
        builder: (context, state) => const ProfileSetupScreen(),
      ),
      
      // Main App with Bottom Navigation
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/cycle-tracker',
            builder: (context, state) => const CycleTrackerScreen(),
          ),
          GoRoute(
            path: '/symptom-log',
            builder: (context, state) => const SymptomLogScreen(),
          ),
          GoRoute(
            path: '/risk-assessment',
            builder: (context, state) => const RiskAssessmentScreen(),
          ),
          GoRoute(
            path: '/education',
            builder: (context, state) => const EducationHubScreen(),
          ),
          GoRoute(
            path: '/telehealth',
            builder: (context, state) => const TelehealthScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
          GoRoute(
            path: '/notifications',
            builder: (context, state) => const NotificationsScreen(),
          ),
        ],
      ),
    ],
  );
});

class MainShell extends StatefulWidget {
  final Widget child;

  const MainShell({super.key, required this.child});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/cycle-tracker');
        break;
      case 2:
        context.go('/risk-assessment');
        break;
      case 3:
        context.go('/education');
        break;
      case 4:
        context.go('/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_outlined),
            activeIcon: Icon(Icons.calendar_today),
            label: 'Cycle',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics_outlined),
            activeIcon: Icon(Icons.analytics),
            label: 'Insights',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school_outlined),
            activeIcon: Icon(Icons.school),
            label: 'Learn',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
