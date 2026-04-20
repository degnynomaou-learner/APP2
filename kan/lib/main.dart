import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_theme.dart';
import 'database/database_helper.dart';
import 'providers/app_provider.dart';
import 'screens/auth/auth_screen.dart';
import 'screens/main_screen.dart';
import 'screens/onboarding/onboarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await DatabaseHelper.initFfi();
  } catch (e) {
    debugPrint('DB init error: $e');
  }

  final prefs = await SharedPreferences.getInstance();
  final seenOnboarding = prefs.getBool('seen_onboarding') ?? false;
  if (!seenOnboarding) {
    await prefs.setBool('seen_onboarding', true);
  }

  final provider = AppProvider();

  // Tenter de restaurer la session existante
  await provider.tryRestoreSession();

  runApp(
    ChangeNotifierProvider.value(
      value: provider,
      child: KanApp(
        showOnboarding: !seenOnboarding,
        isLoggedIn: provider.isLoggedIn,
      ),
    ),
  );
}

class KanApp extends StatelessWidget {
  final bool showOnboarding;
  final bool isLoggedIn;
  const KanApp({super.key, this.showOnboarding = false, this.isLoggedIn = false});

  @override
  Widget build(BuildContext context) {
    Widget home;
    if (showOnboarding) {
      home = const OnboardingScreen();
    } else if (isLoggedIn) {
      home = const MainScreen();
    } else {
      home = const AuthScreen();
    }

    return MaterialApp(
      title: 'KAN - Langue Baoulé',
      theme: AppTheme.theme,
      debugShowCheckedModeBanner: false,
      home: home,
    );
  }
}
