// ignore_for_file: avoid_classes_with_only_static_members
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/auth/login/presentation/cubit/login_cubit.dart';
import '../../features/auth/login/presentation/cubit/login_state.dart';
import '../../features/auth/login/presentation/pages/login_page.dart';
import '../../features/auth/signup/presentation/pages/signup_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/splash/presentation/pages/splash_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );
      case login:
        return MaterialPageRoute(
          builder: (_) => const LoginPage(),
          settings: settings,
        );
      case signup:
        return MaterialPageRoute(
          builder: (_) => const SignUpPage(),
          settings: settings,
        );
      case home:
        return MaterialPageRoute(
          builder: (_) => const HomePage(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );
    }
  }

  static Widget homeBuilder(BuildContext context, LoginState state) {
    if (state is LoginSuccess) {
      debugPrint('🏠 Navigation: LoginSuccess → HomePage');
      return const HomePage();
    } else if (state is LoginInitial) {
      debugPrint('🔄 Navigation: LoginInitial → SplashScreen');
      return const SplashScreen();
    } else if (state is LoginLoading) {
      debugPrint('⏳ Navigation: LoginLoading → LoadingScreen');
      return const Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Loading Chess Community...'),
            ],
          ),
        ),
      );
    } else if (state is LoginFailure) {
      debugPrint('❌ Navigation: LoginFailure → ErrorScreen (${state.message})');
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error: ${state.message}'),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  context.read<LoginCubit>().checkSession();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }
    debugPrint('📝 Navigation: Default → LoginPage');
    return const LoginPage();
  }
}
