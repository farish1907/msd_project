import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

// Import project files
import 'main_screen.dart';
import 'auth_page.dart';
import 'db/database_helper.dart';
import 'firebase_options.dart';

/// 1. REFACTOR: Dedicated Analytics Service for Slides
/// This encapsulates all Firebase logic in one place.
class AnalyticsService {
  static final FirebaseAnalytics instance = FirebaseAnalytics.instance;
  static final FirebaseAnalyticsObserver observer = FirebaseAnalyticsObserver(
    analytics: instance,
  );

  static Future<void> logLogin(String name) async {
    await instance.logLogin(loginMethod: 'email');
    await instance.setUserProperty(name: 'user_name', value: name);
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint("Firebase initialization failed: $e");
  }

  runApp(const FoodJourneyApp());
}

class FoodJourneyApp extends StatelessWidget {
  const FoodJourneyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food Journey',
      theme: _buildAppTheme(),
      // 2. REFACTOR: Using the Service's observer
      navigatorObservers: [AnalyticsService.observer],
      home: const AppConfigurationWrapper(),
    );
  }

  ThemeData _buildAppTheme() {
    return ThemeData(
      primaryColor: const Color(0xFF8DAA91),
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8DAA91)),
    );
  }
}

/// 3. REFACTOR: State Management Wrapper
/// Separates the logic of "Checking User Status" from the "App Theme/Config"
class AppConfigurationWrapper extends StatefulWidget {
  const AppConfigurationWrapper({super.key});

  @override
  State<AppConfigurationWrapper> createState() =>
      _AppConfigurationWrapperState();
}

class _AppConfigurationWrapperState extends State<AppConfigurationWrapper> {
  String? _userName;
  int _userAge = 25;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initAppData();
  }

  Future<void> _initAppData() async {
    final data = await DbHelper().getUser();
    if (data != null) {
      setState(() {
        _userName = data['name'];
        _userAge = data['age'];
      });
    }
    setState(() => _isLoading = false);
  }

  Future<void> _handleLogin(String name, int age) async {
    await DbHelper().saveUser(name, age);
    await AnalyticsService.logLogin(name);
    setState(() {
      _userName = name;
      _userAge = age;
    });
  }

  Future<void> _handleLogout() async {
    await DbHelper().clearUser();
    setState(() => _userName = null);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return _userName == null
        ? AuthPage(onLoginSuccess: _handleLogin)
        : MainNavigationScreen(
            userName: _userName!,
            userAge: _userAge,
            analytics: AnalyticsService.instance,
            onLogout: _handleLogout,
          );
  }
}
