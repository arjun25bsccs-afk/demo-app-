import 'package:material_ui/material_ui.dart';

import 'screens/calculator_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'theme/theme.dart';
import 'widgets/widgets.dart';

class RainWaterApp extends StatefulWidget {
  const RainWaterApp({super.key});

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
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(onCalculate: () => setState(() => _selectedIndex = 1)),
      const CalculatorScreen(),
      const HistoryScreen(),
      const GuideScreen(),
    ];

    return MaterialApp(
      title: 'RainWater Calculator',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: destinations),
        bottomNavigationBar: AppBottomNavBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          items: _navItems,
        ),
      ),
    );
  }
}
