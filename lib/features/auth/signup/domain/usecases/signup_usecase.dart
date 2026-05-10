// lib/features/auth/signup/domain/usecases/signup_usecase.dart
import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failures.dart';
import '../entities/signup_response_entity.dart';
import '../repositories/signup_repository.dart';

class SignUpUseCase {
  SignUpUseCase({required this.repository});

  final ISignUpRepository repository;

  Future<Either<Failure, SignUpResponseEntity>> call({
    required String email,
    required String password,
    required String fullName,
  }) =>
      repository.signUp(email: email, password: password, fullName: fullName);
}
