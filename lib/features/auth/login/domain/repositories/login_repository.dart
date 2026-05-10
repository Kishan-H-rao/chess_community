// lib/features/auth/login/domain/repositories/login_repository.dart
import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';

abstract class ILoginRepository {
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity?>> getCurrentSession();
  Future<Either<Failure, void>> logout();
}
