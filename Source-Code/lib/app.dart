import 'package:material_ui/material_ui.dart';

import 'screens/country_profiles_screen.dart';
import 'screens/culture_match_game_screen.dart';
import 'screens/culture_quiz_screen.dart';
import 'screens/daily_challenge_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/profile_stats_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';
import 'utils/app_transitions.dart';

class RainWaterApp extends StatefulWidget {
  const RainWaterApp({super.key});

  @override
  State<RainWaterApp> createState() => _RainWaterAppState();
}

class _RainWaterAppState extends State<RainWaterApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  bool _showSplash = true;
  int _selectedIndex = 0;

  void _navigateTo(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(
        onExploreCountries: () => _navigateTo(1),
        onOpenMatchGame: () => _navigateTo(2),
        onOpenQuiz: () => _navigateTo(3),
        onOpenDailyChallenge: () => Navigator.of(context).push(
          AppTransitions.fadeScale(const DailyChallengeScreen()),
        ),
      ),
      const CountryProfilesScreen(),
      const CultureMatchGameScreen(),
      const CultureQuizScreen(),
      const ProfileStatsScreen(),
    ];

    return MaterialApp(
      title: 'Matchiva',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 450),
        child: _showSplash
            ? SplashScreen(
                key: const ValueKey('splash'),
                onComplete: () => setState(() => _showSplash = false),
              )
            : Scaffold(
                key: const ValueKey('main'),
                body: IndexedStack(index: _selectedIndex, children: destinations),
                bottomNavigationBar: NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _navigateTo,
                  destinations: const [
                    NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
                    NavigationDestination(icon: Icon(Icons.public_outlined), selectedIcon: Icon(Icons.public), label: 'Countries'),
                    NavigationDestination(icon: Icon(Icons.extension_outlined), selectedIcon: Icon(Icons.extension), label: 'Match'),
                    NavigationDestination(icon: Icon(Icons.quiz_outlined), selectedIcon: Icon(Icons.quiz), label: 'Quiz'),
                    NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
                  ],
                ),
              ),
      ),
    );
  }
}
