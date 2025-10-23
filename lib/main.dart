import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:lunara/core/theme/app_theme.dart';
import 'package:lunara/core/router/app_router.dart';
import 'package:lunara/core/services/notification_service.dart';
import 'package:lunara/core/services/database_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive for local storage
  await Hive.initFlutter();
  
  // Initialize services
  await DatabaseService.initialize();
  await NotificationService.initialize();
  
  runApp(const ProviderScope(child: LunaraApp()));
}

class LunaraApp extends ConsumerWidget {
  const LunaraApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    
    return MaterialApp.router(
      title: 'Lunara',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      routerConfig: router,
    );
  }
}
