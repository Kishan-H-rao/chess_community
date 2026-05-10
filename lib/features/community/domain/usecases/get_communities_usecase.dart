import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/community_entity.dart';
import '../repositories/community_repository.dart';

class GetCommunitiesUseCase {
  GetCommunitiesUseCase({required this.repository});

  final ICommunityRepository repository;

  Future<Either<Failure, List<CommunityEntity>>> call() =>
      repository.getCommunities();
}
