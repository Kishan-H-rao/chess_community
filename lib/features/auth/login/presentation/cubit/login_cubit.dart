// lib/features/auth/login/presentation/cubit/login_cubit.dart
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_session_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({
    required this.loginUseCase,
    required this.getSessionUseCase,
    required this.logoutUseCase,
  }) : super(const LoginInitial());

  final LoginUseCase loginUseCase;
  final GetSessionUseCase getSessionUseCase;
  final LogoutUseCase logoutUseCase;

  Future<void> login(String email, String password) async {
    emit(const LoginLoading());
    final result = await loginUseCase(email: email, password: password);
    result.fold(
      (failure) => emit(LoginFailure(message: failure.message)),
      (user) => emit(LoginSuccess(user: user)),
    );
  }

  Future<void> checkSession() async {
    emit(const LoginLoading());
    final result = await getSessionUseCase();
    result.fold(
      (failure) {
        debugPrint('Session check failed: ${failure.message}');
        emit(const LoginFailure(message: 'No session found'));
      },
      (user) {
        if (user != null) {
          debugPrint('Session found: ${user.email}');
          emit(LoginSuccess(user: user));
        } else {
          debugPrint('No active session - Showing Splash Screen');
          emit(const LoginInitial());
        }
      },
    );
  }

  void onSplashComplete() {
    emit(const LoginFailure(message: 'Ready to login'));
  }

  Future<void> logout() async {
    try {
      final result = await logoutUseCase();
      result.fold(
        (failure) {
          debugPrint('Logout error: ${failure.message}');
          emit(const LoginInitial());
        },
        (_) {
          debugPrint('✅ Logged out - Going back to splash');
          emit(const LoginInitial());
        },
      );
    } catch (e) {
      debugPrint('Logout exception: $e');
      emit(const LoginInitial());
    }
  }
}
