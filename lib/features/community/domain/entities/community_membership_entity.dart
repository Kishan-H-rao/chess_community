import 'package:equatable/equatable.dart';

class CommunityMembershipEntity extends Equatable {
  final String id;
  final String communityId;
  final String userId;
  final String status; // 'pending', 'approved', 'rejected'
  final String? approvedBy;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const CommunityMembershipEntity({
    required this.id,
    required this.communityId,
    required this.userId,
    required this.status,
    this.approvedBy,
    required this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [id, communityId, userId, status, approvedBy, createdAt, updatedAt];
}

class MemberDetailEntity extends Equatable {
  final String membershipId;
  final String userId;
  final String fullName;
  final String? chessComUsername;
  final String? lichessUsername;
  final String status;
  final DateTime requestedAt;

  const MemberDetailEntity({
    required this.membershipId,
    required this.userId,
    required this.fullName,
    this.chessComUsername,
    this.lichessUsername,
    required this.status,
    required this.requestedAt,
  });

  @override
  List<Object?> get props => [
        membershipId,
        userId,
        fullName,
        chessComUsername,
        lichessUsername,
        status,
        requestedAt,
      ];
}
