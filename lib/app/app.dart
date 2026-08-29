import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import '../features/dashboard/screens/dashboard_screen.dart';
import '../features/trips/screens/trips_screen.dart';
import '../features/device/screens/device_screen.dart';
import '../features/splash/screens/splash_screen.dart';

/// Root widget of the JustRide application.
/// Configures named routes so screens can be accessed directly by URL path.
class JustRideApp extends StatelessWidget {
  const JustRideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JustRide',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/trips': (context) => const TripsScreen(),
        '/device': (context) => const DeviceScreen(),
      },
    );
  }
}
