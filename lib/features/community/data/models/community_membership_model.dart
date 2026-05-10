import '../../domain/entities/community_membership_entity.dart';

class CommunityMembershipModel extends CommunityMembershipEntity {
  const CommunityMembershipModel({
    required super.id,
    required super.communityId,
    required super.userId,
    required super.status,
    required super.createdAt,
    super.approvedBy,
    super.updatedAt,
  });

  factory CommunityMembershipModel.fromJson(Map<String, dynamic> json) {
    return CommunityMembershipModel(
      id: json['id'] as String,
      communityId: json['community_id'] as String,
      userId: json['user_id'] as String,
      status: json['status'] as String? ?? 'pending',
      approvedBy: json['approved_by'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at'] as String) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'community_id': communityId,
      'user_id': userId,
      'status': status,
      'approved_by': approvedBy,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}

class MemberDetailModel extends MemberDetailEntity {
  const MemberDetailModel({
    required super.membershipId,
    required super.userId,
    required super.fullName,
    super.chessComUsername,
    super.lichessUsername,
    required super.status,
    required super.requestedAt,
  });

  factory MemberDetailModel.fromJson(Map<String, dynamic> json) {
    final profile = json['profiles'] as Map<String, dynamic>?;

    return MemberDetailModel(
      membershipId: json['id'] as String,
      userId: json['user_id'] as String,
      fullName: profile?['full_name'] as String? ?? 'Unknown User',
      chessComUsername: profile?['chess_com_username'] as String?,
      lichessUsername: profile?['lichess_username'] as String?,
      status: json['status'] as String? ?? 'pending',
      requestedAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': membershipId,
      'user_id': userId,
      'status': status,
      'created_at': requestedAt.toIso8601String(),
      'profiles': {
        'full_name': fullName,
        'chess_com_username': chessComUsername,
        'lichess_username': lichessUsername,
      },
    };
  }
}
