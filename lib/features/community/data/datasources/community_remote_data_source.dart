import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/community_model.dart';

abstract class ICommunityRemoteDataSource {
  Future<CommunityModel> createCommunity({
    required String name,
    required String slug,
  });

  Future<List<CommunityModel>> getCommunities();

  Future<CommunityModel> getCommunityById(String id);

  Future<void> joinCommunity({
    required String communityId,
    required String userId,
  });
}

class CommunityRemoteDataSourceImpl implements ICommunityRemoteDataSource {
  CommunityRemoteDataSourceImpl({required this.supabaseClient});

  final SupabaseClient supabaseClient;

  @override
  Future<CommunityModel> createCommunity({
    required String name,
    required String slug,
  }) async {
    try {
      debugPrint('📱 [COMMUNITY API] POST /rest/v1/communities');
      debugPrint('📱 [COMMUNITY API] Name: $name, Slug: $slug');
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      debugPrint('📱 [COMMUNITY API] Owner ID: $userId');
      
      // First check if community with this slug already exists
      final existing = await supabaseClient
          .from('communities')
          .select()
          .eq('slug', slug)
          .maybeSingle();
      
      if (existing != null) {
        debugPrint('⚠️ [COMMUNITY API] Community with slug "$slug" already exists');
        return CommunityModel.fromJson(existing);
      }
      
      final response = await supabaseClient
          .from('communities')
          .insert({
            'name': name,
            'slug': slug,
            'owner_id': userId,
          })
          .select()
          .single();

      debugPrint('✅ [COMMUNITY API] Created - ID: ${response['id']}');
      debugPrint('📱 [COMMUNITY API] Response: $response');
      return CommunityModel.fromJson(response);
    } on PostgrestException catch (e) {
      debugPrint('❌ [COMMUNITY API] Database Error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [COMMUNITY API] Error: $e');
      throw Exception('Error creating community: $e');
    }
  }

  @override
  Future<List<CommunityModel>> getCommunities() async {
    try {
      debugPrint('📱 [COMMUNITY API] GET /rest/v1/communities');
      final response = await supabaseClient
          .from('communities')
          .select()
          .order('created_at', ascending: false);

      final count = (response as List).length;
      debugPrint('✅ [COMMUNITY API] Fetched $count communities');
      debugPrint('📱 [COMMUNITY API] Response: $response');
      return List<CommunityModel>.from(
        (response as List).map((json) => CommunityModel.fromJson(json)),
      );
    } on PostgrestException catch (e) {
      debugPrint('❌ [COMMUNITY API] Database Error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [COMMUNITY API] Error: $e');
      throw Exception('Error fetching communities: $e');
    }
  }

  @override
  Future<CommunityModel> getCommunityById(String id) async {
    try {
      debugPrint('📱 [COMMUNITY API] GET /rest/v1/communities?id=$id');
      final response = await supabaseClient
          .from('communities')
          .select()
          .eq('id', id)
          .single();

      debugPrint('✅ [COMMUNITY API] Found - ID: ${response['id']}');
      debugPrint('📱 [COMMUNITY API] Response: $response');
      return CommunityModel.fromJson(response);
    } on PostgrestException catch (e) {
      debugPrint('❌ [COMMUNITY API] Database Error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [COMMUNITY API] Error: $e');
      throw Exception('Error fetching community: $e');
    }
  }

  @override
  Future<void> joinCommunity({
    required String communityId,
    required String userId,
  }) async {
    try {
      debugPrint('📱 [COMMUNITY API] POST /rest/v1/community_members');
      debugPrint('📱 [COMMUNITY API] Community ID: $communityId, User ID: $userId');
      await supabaseClient.from('community_members').insert({
        'community_id': communityId,
        'user_id': userId,
        'status': 'active',
      });
      debugPrint('✅ [COMMUNITY API] Member added');
    } on PostgrestException catch (e) {
      if (e.code != '23505') {
        // 23505 is unique violation - already a member
        debugPrint('❌ [COMMUNITY API] Database Error: ${e.message}');
        throw Exception('Database error: ${e.message}');
      } else {
        debugPrint('⚠️ [COMMUNITY API] Already a member');
      }
    } catch (e) {
      debugPrint('❌ [COMMUNITY API] Error: $e');
      throw Exception('Error joining community: $e');
    }
  }
}
