// ignore_for_file: avoid_classes_with_only_static_members
import 'package:flutter/material.dart';
import '../../features/auth/login/presentation/pages/login_page.dart';
import '../../features/auth/signup/presentation/pages/signup_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/splash/presentation/pages/splash_screen.dart';

/// Central routing configuration for the Chess Community app.
class AppRouter {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _route(const SplashScreen(), settings);
      case login:
        return _route(const LoginPage(), settings);
      case signup:
        return _route(const SignUpPage(), settings);
      case home:
        return _route(const HomePage(), settings);
      default:
        return _route(const SplashScreen(), settings);
    }
  }

  static Route<dynamic> _route(Widget page, RouteSettings settings) =>
      MaterialPageRoute(builder: (_) => page, settings: settings);

  static void logNavigation(String routeName) =>
      debugPrint('🔀 Navigation to: $routeName');
}
