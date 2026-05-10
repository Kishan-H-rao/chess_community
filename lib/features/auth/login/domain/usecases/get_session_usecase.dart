// lib/features/auth/login/domain/usecases/get_session_usecase.dart
import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/login_repository.dart';

class GetSessionUseCase {
  GetSessionUseCase({required this.repository});

  final ILoginRepository repository;

  Future<Either<Failure, UserEntity?>> call() =>
      repository.getCurrentSession();
}
