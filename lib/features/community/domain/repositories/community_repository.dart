// lib/features/community/domain/repositories/community_repository.dart
import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failures.dart';
import '../entities/community_entity.dart';

abstract class ICommunityRepository {
  Future<Either<Failure, CommunityEntity>> createCommunity({
    required String name,
    required String slug,
  });

  Future<Either<Failure, List<CommunityEntity>>> getCommunities();

  Future<Either<Failure, CommunityEntity>> getCommunityById(String id);

  Future<Either<Failure, void>> joinCommunity({
    required String communityId,
    required String userId,
  });
}
