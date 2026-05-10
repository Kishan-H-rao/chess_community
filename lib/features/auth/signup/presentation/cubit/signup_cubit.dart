// lib/features/auth/signup/presentation/cubit/signup_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/signup_usecase.dart';
import 'signup_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit({required this.signUpUseCase}) : super(const SignUpInitial());

  final SignUpUseCase signUpUseCase;

  Future<void> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    emit(const SignUpLoading());
    final result = await signUpUseCase(
      email: email,
      password: password,
      fullName: fullName,
    );

    result.fold(
      (failure) => emit(SignUpFailure(message: failure.message)),
      (user) => emit(SignUpSuccess(user: user)),
    );
  }
}
