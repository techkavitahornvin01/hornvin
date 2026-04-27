
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hornvin/auth/intro_screen.dart';
import 'package:hornvin/screens/garage_dashboard_page.dart';
import 'package:hornvin/screens/garage_orders_page.dart';
import 'package:hornvin/screens/garage_products_page.dart';
import 'package:hornvin/screens/home_screen.dart';
import 'package:hornvin/screens/signup_screen.dart';
import 'package:hornvin/widgets/app_theme.dart.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );
    return MaterialApp(
     title: 'Hornvin',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/splash',
      routes: { 
        '/splash': (context) => const SplashScreen(),
        '/intro': (context) => const IntroScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/home': (context) => const HomeScreen(),
        'garage_dashboard': (context) => const GarageDashboardPage(),
        'garage_orders': (context) => const GarageOrdersPage(),
        'garage_products': (context) => const GarageProductsPage(),

      },
    );
  }
}

