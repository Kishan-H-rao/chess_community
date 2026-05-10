import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/community_membership_entity.dart';

abstract class ICommunityMembershipRepository {
  Future<Either<Failure, void>> requestToJoinCommunity(String communityId);

  Future<Either<Failure, List<MemberDetailEntity>>> getPendingRequests(String communityId);

  Future<Either<Failure, List<MemberDetailEntity>>> getApprovedMembers(String communityId);

  Future<Either<Failure, List<MemberDetailEntity>>> getRejectedMembers(String communityId);

  Future<Either<Failure, String?>> getUserMembershipStatus(String communityId);

  Future<Either<Failure, void>> approveMember(String membershipId, String approverUserId);

  Future<Either<Failure, void>> rejectMember(String membershipId, String approverUserId);

  Future<Either<Failure, void>> removeMember(String membershipId);

  Stream<Either<Failure, List<MemberDetailEntity>>> listenToPendingRequests(String communityId);

  Stream<Either<Failure, String?>> listenToUserMembershipStatus(String communityId);
}
