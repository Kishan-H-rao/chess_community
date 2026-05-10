import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/community_entity.dart';
import '../../domain/repositories/community_repository.dart';
import '../datasources/community_remote_data_source.dart';

class CommunityRepositoryImpl implements ICommunityRepository {
  CommunityRepositoryImpl({required this.remoteDataSource});

  final ICommunityRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, CommunityEntity>> createCommunity({
    required String name,
    required String slug,
  }) async {
    try {
      final result = await remoteDataSource.createCommunity(
        name: name,
        slug: slug,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CommunityEntity>>> getCommunities() async {
    try {
      final result = await remoteDataSource.getCommunities();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CommunityEntity>> getCommunityById(
      String id) async {
    try {
      final result = await remoteDataSource.getCommunityById(id);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> joinCommunity({
    required String communityId,
    required String userId,
  }) async {
    try {
      await remoteDataSource.joinCommunity(
        communityId: communityId,
        userId: userId,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
