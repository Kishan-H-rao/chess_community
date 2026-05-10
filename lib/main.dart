import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/config/environment.dart';
import 'core/core.dart';
import 'core/routes/app_router.dart';
import 'features/auth/login/presentation/pages/login_page.dart';
import 'features/home/presentation/pages/home_page.dart';
import 'features/splash/presentation/pages/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    debugPrint('▶️ Starting Chess Community App Initialization');
    
    // Initialize environment configuration
    await Environment.init();

    if (!Environment.validate()) {
      throw Exception('Invalid environment configuration');
    }

    debugPrint(Environment.debugInfo());

    // Initialize Supabase with environment variables
    debugPrint('🔐 Initializing Supabase...');
    await Supabase.initialize(
      url: Environment.supabaseUrl,
      anonKey: Environment.supabaseAnonKey,
    );
    debugPrint('✅ Supabase initialization completed');

    // Setup Service Locator (Dependency Injection)
    debugPrint('📦 Setting up Service Locator...');
    await setupServiceLocator();
    debugPrint('✅ Service Locator setup completed');
    
    debugPrint('🚀 Launching Chess Community App');
    runApp(const ChessLeagueApp());
  } catch (e) {
    debugPrint('❌ App Initialization Error: $e');
    runApp(ErrorApp(error: e.toString()));
  }
}

class ErrorApp extends StatelessWidget {
  const ErrorApp({required this.error, super.key});

  final String error;

  @override
  Widget build(BuildContext context) =>
      MaterialApp(
        title: 'Chess Community - Error',
        theme: ThemeData(primarySwatch: Colors.red),
        home: Scaffold(
          appBar: AppBar(title: const Text('Initialization Error')),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 24),
                  const Text(
                    'Failed to Initialize App',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    error,
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Please ensure:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text('1. .env file exists in project root'),
                  const Text('2. SUPABASE_URL is set'),
                  const Text('3. SUPABASE_ANON_KEY is set'),
                ],
              ),
            ),
          ),
        ),
      );
}

class ChessLeagueApp extends StatelessWidget {
  const ChessLeagueApp({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<LoginCubit>(
      create: (context) => getIt<LoginCubit>()..checkSession(),
      child: MaterialApp(
        title: 'Chess Community',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        // Use BlocBuilder to determine which screen to show
        home: const _AppShell(),
        onGenerateRoute: AppRouter.generateRoute,
      ),
    );
}

/// Root shell widget that responds to authentication state
class _AppShell extends StatelessWidget {
  const _AppShell();

  @override
  Widget build(BuildContext context) => BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        if (state is LoginSuccess) {
          debugPrint('✅ User authenticated - Showing HomePage');
          return const HomePage();
        } else if (state is LoginLoading) {
          debugPrint('⏳ Auth check in progress - Showing LoadingScreen');
          return const Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Initializing Chess Community...'),
                ],
              ),
            ),
          );
        } else if (state is LoginFailure) {
          debugPrint('❌ Auth failed - Showing LoginPage: ${state.message}');
          return const LoginPage();
        } else {
          // LoginInitial state
          debugPrint('📝 Initial state - Showing SplashScreen');
          return const SplashScreen();
        }
      },
    );
}
