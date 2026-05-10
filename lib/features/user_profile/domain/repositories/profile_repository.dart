// lib/features/user_profile/domain/repositories/profile_repository.dart
import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failures.dart';
import '../entities/profile_entity.dart';

abstract class IProfileRepository {
  Future<Either<Failure, ProfileEntity>> getProfile(String userId);

  Future<Either<Failure, ProfileEntity>> updateProfile({
    required String userId,
    String? fullName,
  });
}
