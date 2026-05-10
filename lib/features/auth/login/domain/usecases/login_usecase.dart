// lib/features/auth/login/domain/usecases/login_usecase.dart
import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/login_repository.dart';

class LoginUseCase {
  LoginUseCase({required this.repository});

  final ILoginRepository repository;

  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String password,
  }) =>
      repository.login(email: email, password: password);
}
