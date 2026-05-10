import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/community_membership_entity.dart';
import '../repositories/community_membership_repository.dart';

// Usecase: Request to join community
class RequestToJoinCommunityUseCase {
  RequestToJoinCommunityUseCase({required this.repository});

  final ICommunityMembershipRepository repository;

  Future<Either<Failure, void>> call({required String communityId}) {
    return repository.requestToJoinCommunity(communityId);
  }
}

// Usecase: Get pending membership requests (for admins)
class GetPendingRequestsUseCase {
  GetPendingRequestsUseCase({required this.repository});

  final ICommunityMembershipRepository repository;

  Future<Either<Failure, List<MemberDetailEntity>>> call({required String communityId}) {
    return repository.getPendingRequests(communityId);
  }
}

// Usecase: Get approved members
class GetApprovedMembersUseCase {
  GetApprovedMembersUseCase({required this.repository});

  final ICommunityMembershipRepository repository;

  Future<Either<Failure, List<MemberDetailEntity>>> call({required String communityId}) {
    return repository.getApprovedMembers(communityId);
  }
}

// Usecase: Get rejected members
class GetRejectedMembersUseCase {
  GetRejectedMembersUseCase({required this.repository});

  final ICommunityMembershipRepository repository;

  Future<Either<Failure, List<MemberDetailEntity>>> call({required String communityId}) {
    return repository.getRejectedMembers(communityId);
  }
}

// Usecase: Get user membership status
class GetUserMembershipStatusUseCase {
  GetUserMembershipStatusUseCase({required this.repository});

  final ICommunityMembershipRepository repository;

  Future<Either<Failure, String?>> call({required String communityId}) {
    return repository.getUserMembershipStatus(communityId);
  }
}

// Usecase: Approve member request
class ApproveMemberUseCase {
  ApproveMemberUseCase({required this.repository});

  final ICommunityMembershipRepository repository;

  Future<Either<Failure, void>> call({
    required String membershipId,
    required String approverUserId,
  }) {
    return repository.approveMember(membershipId, approverUserId);
  }
}

// Usecase: Reject member request
class RejectMemberUseCase {
  RejectMemberUseCase({required this.repository});

  final ICommunityMembershipRepository repository;

  Future<Either<Failure, void>> call({
    required String membershipId,
    required String approverUserId,
  }) {
    return repository.rejectMember(membershipId, approverUserId);
  }
}

// Usecase: Remove member
class RemoveMemberUseCase {
  RemoveMemberUseCase({required this.repository});

  final ICommunityMembershipRepository repository;

  Future<Either<Failure, void>> call({required String membershipId}) {
    return repository.removeMember(membershipId);
  }
}

// Usecase: Listen to pending requests (real-time)
class ListenToPendingRequestsUseCase {
  ListenToPendingRequestsUseCase({required this.repository});

  final ICommunityMembershipRepository repository;

  Stream<Either<Failure, List<MemberDetailEntity>>> call({required String communityId}) {
    return repository.listenToPendingRequests(communityId);
  }
}

// Usecase: Listen to user membership status (real-time)
class ListenToUserMembershipStatusUseCase {
  ListenToUserMembershipStatusUseCase({required this.repository});

  final ICommunityMembershipRepository repository;

  Stream<Either<Failure, String?>> call({required String communityId}) {
    return repository.listenToUserMembershipStatus(communityId);
  }
}
