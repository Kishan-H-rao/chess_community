import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../datasources/community_membership_remote_data_source.dart';
import '../../domain/entities/community_membership_entity.dart';
import '../../domain/repositories/community_membership_repository.dart';

class CommunityMembershipRepositoryImpl implements ICommunityMembershipRepository {
  CommunityMembershipRepositoryImpl({required this.remoteDataSource});

  final ICommunityMembershipRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, void>> requestToJoinCommunity(String communityId) async {
    try {
      final result = await remoteDataSource.requestToJoinCommunity(communityId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MemberDetailEntity>>> getPendingRequests(
    String communityId,
  ) async {
    try {
      final result = await remoteDataSource.getPendingRequests(communityId);
      return Right(result.cast<MemberDetailEntity>());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MemberDetailEntity>>> getApprovedMembers(
    String communityId,
  ) async {
    try {
      final result = await remoteDataSource.getApprovedMembers(communityId);
      return Right(result.cast<MemberDetailEntity>());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MemberDetailEntity>>> getRejectedMembers(
    String communityId,
  ) async {
    try {
      final result = await remoteDataSource.getRejectedMembers(communityId);
      return Right(result.cast<MemberDetailEntity>());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String?>> getUserMembershipStatus(String communityId) async {
    try {
      final result = await remoteDataSource.getUserMembershipStatus(communityId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> approveMember(
    String membershipId,
    String approverUserId,
  ) async {
    try {
      final result = await remoteDataSource.approveMember(membershipId, approverUserId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> rejectMember(
    String membershipId,
    String approverUserId,
  ) async {
    try {
      final result = await remoteDataSource.rejectMember(membershipId, approverUserId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> removeMember(String membershipId) async {
    try {
      final result = await remoteDataSource.removeMember(membershipId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<MemberDetailEntity>>> listenToPendingRequests(
    String communityId,
  ) {
    return remoteDataSource.listenToPendingRequests(communityId).map<
        Either<Failure, List<MemberDetailEntity>>>((members) {
      return Right(members.cast<MemberDetailEntity>());
    }).handleError(
      (error, stackTrace) {
        return Left(ServerFailure(error.toString()));
      },
      test: (error) => true,
    );
  }

  @override
  Stream<Either<Failure, String?>> listenToUserMembershipStatus(
    String communityId,
  ) {
    return remoteDataSource.listenToUserMembershipStatus(communityId).map<
        Either<Failure, String?>>((status) {
      return Right(status);
    }).handleError(
      (error, stackTrace) {
        return Left(ServerFailure(error.toString()));
      },
      test: (error) => true,
    );
  }
}
