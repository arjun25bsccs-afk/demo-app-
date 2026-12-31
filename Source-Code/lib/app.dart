import 'package:material_ui/material_ui.dart';

import 'screens/calculator_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'screens/login_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/register_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/theme.dart';
import 'widgets/widgets.dart';

enum _AppStage { splash, onboarding, login, register, forgotPassword, main }

class RainWaterApp extends StatefulWidget {
  const RainWaterApp({
    super.key,
    this.skipSplash = false,
    this.splashDuration = const Duration(milliseconds: 1800),
  });

  final bool skipSplash;
  final Duration splashDuration;

  @override
  State<RainWaterApp> createState() => _RainWaterAppState();
}

class _RainWaterAppState extends State<RainWaterApp> {
  static const _navItems = <AppNavItem>[
    AppNavItem(label: 'Home', icon: Icons.home_outlined, selectedIcon: Icons.home),
    AppNavItem(label: 'Calculate', icon: Icons.calculate_outlined, selectedIcon: Icons.calculate),
    AppNavItem(label: 'History', icon: Icons.history_outlined, selectedIcon: Icons.history),
    AppNavItem(label: 'Guide', icon: Icons.menu_book_outlined, selectedIcon: Icons.menu_book),
  ];

  final ThemeMode _themeMode = ThemeMode.system;
  late _AppStage _stage = widget.skipSplash ? _AppStage.main : _AppStage.splash;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(onCalculate: () => setState(() => _selectedIndex = 1)),
      const CalculatorScreen(),
      const HistoryScreen(),
      const GuideScreen(),
    ];

    final homeChild = switch (_stage) {
      _AppStage.splash => SplashScreen(
          key: const ValueKey('splash'),
          duration: widget.splashDuration,
          onComplete: () => setState(() => _stage = _AppStage.onboarding),
        ),
      _AppStage.onboarding => OnboardingScreen(
          key: const ValueKey('onboarding'),
          onContinue: () => setState(() => _stage = _AppStage.main),
          onSignIn: () => setState(() => _stage = _AppStage.login),
        ),
      _AppStage.login => LoginScreen(
          key: const ValueKey('login'),
          onLoginSuccess: () => setState(() => _stage = _AppStage.main),
          onCreateAccount: () => setState(() => _stage = _AppStage.register),
          onForgotPassword: () => setState(() => _stage = _AppStage.forgotPassword),
          onBack: () => setState(() => _stage = _AppStage.onboarding),
        ),
      _AppStage.forgotPassword => ForgotPasswordScreen(
          key: const ValueKey('forgotPassword'),
          onBack: () => setState(() => _stage = _AppStage.login),
        ),
      _AppStage.register => RegisterScreen(
          key: const ValueKey('register'),
          onRegisterSuccess: () => setState(() => _stage = _AppStage.main),
          onSignIn: () => setState(() => _stage = _AppStage.login),
          onBack: () => setState(() => _stage = _AppStage.login),
        ),
      _AppStage.main => Scaffold(
          key: const ValueKey('main'),
          body: IndexedStack(index: _selectedIndex, children: destinations),
          bottomNavigationBar: AppBottomNavBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) => setState(() => _selectedIndex = index),
            items: _navItems,
          ),
        ),
    };

    return MaterialApp(
      title: 'Salary Scope',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        child: homeChild,
      ),
    );
  }
}
