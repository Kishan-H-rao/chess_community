import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failures.dart';
import '../repositories/login_repository.dart';

class LogoutUseCase {
  LogoutUseCase({required this.repository});

  final ILoginRepository repository;

  Future<Either<Failure, void>> call() => repository.logout();
}
