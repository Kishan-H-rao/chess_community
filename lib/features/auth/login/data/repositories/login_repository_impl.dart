// lib/features/auth/login/data/repositories/login_repository_impl.dart
import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/login_repository.dart';
import '../datasources/login_remote_data_source.dart';

class LoginRepositoryImpl implements ILoginRepository {
  LoginRepositoryImpl({required this.loginRemoteDataSource});

  final ILoginRemoteDataSource loginRemoteDataSource;

  @override
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  }) async {
    try {
      final result = await loginRemoteDataSource.login(
        email: email,
        password: password,
      );
      return Right(result.toEntity());
    } on AuthFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity?>> getCurrentSession() async {
    try {
      final result = await loginRemoteDataSource.getCurrentSession();
      return Right(result?.toEntity());
    } on AuthFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await loginRemoteDataSource.logout();
      return const Right(null);
    } on AuthFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
