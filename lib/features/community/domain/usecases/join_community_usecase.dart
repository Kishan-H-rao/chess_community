import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/community_repository.dart';

class JoinCommunityUseCase {
  JoinCommunityUseCase({required this.repository});

  final ICommunityRepository repository;

  Future<Either<Failure, void>> call({
    required String communityId,
    required String userId,
  }) =>
      repository.joinCommunity(
        communityId: communityId,
        userId: userId,
      );
}
