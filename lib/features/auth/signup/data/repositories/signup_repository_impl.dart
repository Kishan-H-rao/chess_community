// lib/features/auth/signup/data/repositories/signup_repository_impl.dart
import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failures.dart';
import '../../domain/entities/signup_response_entity.dart';
import '../../domain/repositories/signup_repository.dart';
import '../datasources/signup_remote_data_source.dart';

class SignUpRepositoryImpl implements ISignUpRepository {
  SignUpRepositoryImpl({required this.signUpRemoteDataSource});

  final ISignUpRemoteDataSource signUpRemoteDataSource;

  @override
  Future<Either<Failure, SignUpResponseEntity>> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      final result = await signUpRemoteDataSource.signUp(
        email: email,
        password: password,
        fullName: fullName,
      );
      return Right(result.toEntity());
    } on AuthFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
