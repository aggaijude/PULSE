import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'theme.dart';
import 'screens/splash_screen.dart';
import 'screens/home_dashboard_screen.dart';
import 'screens/tasks_screen.dart';
import 'screens/streak_stats_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/active_alarm_screen.dart';
import 'screens/completion_check_in_screen.dart';
import 'services/database_service.dart';
import 'services/notification_service.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseService.init();
  await NotificationService.init(navigatorKey);
  
  String? initialRoute;
  String? initialPayload;

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  final NotificationAppLaunchDetails? notificationAppLaunchDetails =
      await flutterLocalNotificationsPlugin.getNotificationAppLaunchDetails();

  if (notificationAppLaunchDetails?.didNotificationLaunchApp ?? false) {
    initialPayload = notificationAppLaunchDetails!.notificationResponse?.payload;
    if (initialPayload != null) {
      initialRoute = '/active_alarm';
    }
  }

  final prefs = await SharedPreferences.getInstance();
  final bool isDark = prefs.getBool('isDarkMode') ?? true;
  PulseApp.themeNotifier.value = isDark ? ThemeMode.dark : ThemeMode.light;

  runApp(PulseApp(initialRoute: initialRoute, initialPayload: initialPayload));
}

class PulseApp extends StatelessWidget {
  static final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.dark);

  final String? initialRoute;
  final String? initialPayload;

  const PulseApp({super.key, this.initialRoute, this.initialPayload});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, currentMode, child) {
        return MaterialApp(
          title: 'Pulse',
          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          theme: PulseTheme.lightThemeData,
          darkTheme: PulseTheme.themeData,
          themeMode: currentMode,
          onGenerateInitialRoutes: (initialRouteName) {
        if (initialRoute == '/active_alarm' && initialPayload != null) {
          return [
            MaterialPageRoute(builder: (context) => const PulseHomeScaffold()),
            MaterialPageRoute(builder: (context) => ActiveAlarmScreen(reminderId: initialPayload!)),
          ];
        }
        return [
          MaterialPageRoute(builder: (context) => const SplashScreen()),
        ];
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/active_alarm') {
          final String reminderId = settings.arguments as String? ?? '';
          return MaterialPageRoute(
            builder: (context) => ActiveAlarmScreen(reminderId: reminderId),
          );
        }
        if (settings.name == '/completion_check_in') {
          final String reminderId = settings.arguments as String? ?? '';
          return MaterialPageRoute(
            builder: (context) => CompletionCheckInScreen(reminderId: reminderId),
          );
        }
        return null;
      },
    );
  });
  }
}

class PulseHomeScaffold extends StatefulWidget {
  const PulseHomeScaffold({super.key});

  @override
  State<PulseHomeScaffold> createState() => _PulseHomeScaffoldState();
}

class _PulseHomeScaffoldState extends State<PulseHomeScaffold> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeDashboardScreen(),
    const TasksScreen(),
    const StreakStatsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PulseTheme.background,
      body: _screens[_currentIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          backgroundColor: PulseTheme.background.withOpacity(0.8),
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: PulseTheme.primary,
          unselectedItemColor: PulseTheme.onSurfaceVariant,
          selectedLabelStyle: PulseTheme.themeData.textTheme.labelSmall,
          unselectedLabelStyle: PulseTheme.themeData.textTheme.labelSmall,
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              activeIcon: Icon(Icons.dashboard),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.checklist_outlined),
              activeIcon: Icon(Icons.checklist),
              label: 'Tasks',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.query_stats_outlined),
              activeIcon: Icon(Icons.query_stats),
              label: 'Stats',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
