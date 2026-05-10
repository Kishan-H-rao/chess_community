import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/community_membership_model.dart';

abstract class ICommunityMembershipRemoteDataSource {
  Future<void> requestToJoinCommunity(String communityId);

  Future<List<MemberDetailModel>> getPendingRequests(String communityId);

  Future<List<MemberDetailModel>> getApprovedMembers(String communityId);

  Future<List<MemberDetailModel>> getRejectedMembers(String communityId);

  Future<String?> getUserMembershipStatus(String communityId);

  Future<void> approveMember(String membershipId, String approverUserId);

  Future<void> rejectMember(String membershipId, String approverUserId);

  Future<void> removeMember(String membershipId);

  Stream<List<MemberDetailModel>> listenToPendingRequests(String communityId);

  Stream<String?> listenToUserMembershipStatus(String communityId);
}

class CommunityMembershipRemoteDataSourceImpl implements ICommunityMembershipRemoteDataSource {
  CommunityMembershipRemoteDataSourceImpl({required this.supabaseClient});

  final SupabaseClient supabaseClient;

  @override
  Future<void> requestToJoinCommunity(String communityId) async {
    try {
      debugPrint('📱 [MEMBERSHIP API] POST /rest/v1/community_members - Request to join');
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      debugPrint('📱 [MEMBERSHIP API] Community ID: $communityId, User ID: $userId');

      await supabaseClient.from('community_members').insert({
        'community_id': communityId,
        'user_id': userId,
        // Status defaults to 'pending' in database
      });

      debugPrint('✅ [MEMBERSHIP API] Join request sent successfully');
    } on PostgrestException catch (e) {
      if (e.code == '23505') {
        // Duplicate key - user already has a membership
        debugPrint('⚠️ [MEMBERSHIP API] User already has membership for this community');
        throw Exception('You already have a membership for this community');
      }
      debugPrint('❌ [MEMBERSHIP API] Database Error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [MEMBERSHIP API] Error requesting to join: $e');
      throw Exception('Error requesting to join: $e');
    }
  }

  @override
  Future<List<MemberDetailModel>> getPendingRequests(String communityId) async {
    try {
      debugPrint('📱 [MEMBERSHIP API] GET /rest/v1/community_members - Pending requests');
      debugPrint('📱 [MEMBERSHIP API] Community ID: $communityId');

      final response = await supabaseClient
          .from('community_members')
          .select('*, profiles(full_name, chess_com_username, lichess_username)')
          .eq('community_id', communityId)
          .eq('status', 'pending')
          .order('created_at', ascending: false);

      debugPrint('✅ [MEMBERSHIP API] Fetched ${(response as List).length} pending requests');

      return List<MemberDetailModel>.from(
        (response as List).map((json) => MemberDetailModel.fromJson(json)),
      );
    } on PostgrestException catch (e) {
      debugPrint('❌ [MEMBERSHIP API] Database Error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [MEMBERSHIP API] Error fetching pending requests: $e');
      throw Exception('Error fetching pending requests: $e');
    }
  }

  @override
  Future<List<MemberDetailModel>> getApprovedMembers(String communityId) async {
    try {
      debugPrint('📱 [MEMBERSHIP API] GET /rest/v1/community_members - Approved members');
      debugPrint('📱 [MEMBERSHIP API] Community ID: $communityId');

      final response = await supabaseClient
          .from('community_members')
          .select('*, profiles(full_name, chess_com_username, lichess_username)')
          .eq('community_id', communityId)
          .eq('status', 'approved')
          .order('created_at', ascending: false);

      debugPrint('✅ [MEMBERSHIP API] Fetched ${(response as List).length} approved members');

      return List<MemberDetailModel>.from(
        (response as List).map((json) => MemberDetailModel.fromJson(json)),
      );
    } on PostgrestException catch (e) {
      debugPrint('❌ [MEMBERSHIP API] Database Error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [MEMBERSHIP API] Error fetching approved members: $e');
      throw Exception('Error fetching approved members: $e');
    }
  }

  @override
  Future<List<MemberDetailModel>> getRejectedMembers(String communityId) async {
    try {
      debugPrint('📱 [MEMBERSHIP API] GET /rest/v1/community_members - Rejected members');
      debugPrint('📱 [MEMBERSHIP API] Community ID: $communityId');

      final response = await supabaseClient
          .from('community_members')
          .select('*, profiles(full_name, chess_com_username, lichess_username)')
          .eq('community_id', communityId)
          .eq('status', 'rejected')
          .order('created_at', ascending: false);

      debugPrint('✅ [MEMBERSHIP API] Fetched ${(response as List).length} rejected members');

      return List<MemberDetailModel>.from(
        (response as List).map((json) => MemberDetailModel.fromJson(json)),
      );
    } on PostgrestException catch (e) {
      debugPrint('❌ [MEMBERSHIP API] Database Error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [MEMBERSHIP API] Error fetching rejected members: $e');
      throw Exception('Error fetching rejected members: $e');
    }
  }

  @override
  Future<String?> getUserMembershipStatus(String communityId) async {
    try {
      debugPrint('📱 [MEMBERSHIP API] GET /rest/v1/community_members - User status');
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) {
        return null;
      }

      debugPrint('📱 [MEMBERSHIP API] Community ID: $communityId, User ID: $userId');

      final response = await supabaseClient
          .from('community_members')
          .select('status')
          .eq('community_id', communityId)
          .eq('user_id', userId)
          .maybeSingle();

      if (response == null) {
        debugPrint('📱 [MEMBERSHIP API] User has no membership');
        return null; // Not a member
      }

      debugPrint('✅ [MEMBERSHIP API] User status: ${response['status']}');
      return response['status'] as String?;
    } on PostgrestException catch (e) {
      debugPrint('❌ [MEMBERSHIP API] Database Error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [MEMBERSHIP API] Error fetching user status: $e');
      throw Exception('Error fetching user status: $e');
    }
  }

  @override
  Future<void> approveMember(String membershipId, String approverUserId) async {
    try {
      debugPrint('📱 [MEMBERSHIP API] UPDATE /rest/v1/community_members - Approve');
      debugPrint('📱 [MEMBERSHIP API] Membership ID: $membershipId');

      await supabaseClient.from('community_members').update({
        'status': 'approved',
        'approved_by': approverUserId,
        'updated_at': DateTime.now().toIso8601String(),
      }).eq('id', membershipId);

      debugPrint('✅ [MEMBERSHIP API] Member approved successfully');
    } on PostgrestException catch (e) {
      debugPrint('❌ [MEMBERSHIP API] Database Error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [MEMBERSHIP API] Error approving member: $e');
      throw Exception('Error approving member: $e');
    }
  }

  @override
  Future<void> rejectMember(String membershipId, String approverUserId) async {
    try {
      debugPrint('📱 [MEMBERSHIP API] UPDATE /rest/v1/community_members - Reject');
      debugPrint('📱 [MEMBERSHIP API] Membership ID: $membershipId');

      await supabaseClient.from('community_members').update({
        'status': 'rejected',
        'approved_by': approverUserId,
        'updated_at': DateTime.now().toIso8601String(),
      }).eq('id', membershipId);

      debugPrint('✅ [MEMBERSHIP API] Member rejected successfully');
    } on PostgrestException catch (e) {
      debugPrint('❌ [MEMBERSHIP API] Database Error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [MEMBERSHIP API] Error rejecting member: $e');
      throw Exception('Error rejecting member: $e');
    }
  }

  @override
  Future<void> removeMember(String membershipId) async {
    try {
      debugPrint('📱 [MEMBERSHIP API] DELETE /rest/v1/community_members');
      debugPrint('📱 [MEMBERSHIP API] Membership ID: $membershipId');

      await supabaseClient.from('community_members').delete().eq('id', membershipId);

      debugPrint('✅ [MEMBERSHIP API] Member removed successfully');
    } on PostgrestException catch (e) {
      debugPrint('❌ [MEMBERSHIP API] Database Error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [MEMBERSHIP API] Error removing member: $e');
      throw Exception('Error removing member: $e');
    }
  }

  @override
  Stream<List<MemberDetailModel>> listenToPendingRequests(String communityId) {
    return supabaseClient
        .from('community_members')
        .stream(primaryKey: ['id'])
        .map((rows) {
      debugPrint('📡 [MEMBERSHIP STREAM] Received ${rows.length} pending requests');
      return List<MemberDetailModel>.from(
        rows
            .where((row) => row['status'] == 'pending')
            .map((row) => MemberDetailModel.fromJson({...row, 'profiles': {}})),
      );
    });
  }

  @override
  Stream<String?> listenToUserMembershipStatus(String communityId) {
    final userId = supabaseClient.auth.currentUser?.id;
    if (userId == null) {
      return Stream.value(null);
    }

    return supabaseClient
        .from('community_members')
        .stream(primaryKey: ['id'])
        .map((rows) {
      final userRows = rows
          .where((row) => row['user_id'] == userId && row['community_id'] == communityId)
          .toList();

      if (userRows.isEmpty) {
        debugPrint('📡 [MEMBERSHIP STREAM] User has no membership');
        return null;
      }
      final status = userRows.first['status'] as String?;
      debugPrint('📡 [MEMBERSHIP STREAM] User status updated: $status');
      return status;
    });
  }
}
