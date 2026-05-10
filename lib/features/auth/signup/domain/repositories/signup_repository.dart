// lib/features/auth/signup/domain/repositories/signup_repository.dart
// ignore_for_file: one_member_abstracts
import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failures.dart';
import '../entities/signup_response_entity.dart';

abstract class ISignUpRepository {
  Future<Either<Failure, SignUpResponseEntity>> signUp({
    required String email,
    required String password,
    required String fullName,
  });
}
