import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/tournament_model.dart';
import '../models/team_model.dart';
import '../models/participant_model.dart';

abstract class ITournamentRemoteDataSource {
  // Tournament
  Future<TournamentModel> createTournament({
    required String name,
    required String communityId,
  });

  Future<List<TournamentModel>> getTournaments(String communityId);

  Future<TournamentModel> getTournamentById(String id);

  // Team
  Future<TeamModel> createTeam({
    required String tournamentId,
    required String name,
    required String code,
    required String captainId,
  });

  Future<List<TeamModel>> getTeamsByTournament(String tournamentId);

  Future<TeamModel> getTeamById(String id);

  // Participant (Roster)
  Future<ParticipantModel> addParticipant({
    required String tournamentId,
    required String teamId,
    required String userId,
    required String poolCategory,
    required int startingRating,
  });

  Future<List<ParticipantModel>> getParticipantsByTeam(String teamId);

  Future<List<ParticipantModel>> getParticipantsByTournament(String tournamentId);
}

class TournamentRemoteDataSourceImpl implements ITournamentRemoteDataSource {
  TournamentRemoteDataSourceImpl({required this.supabaseClient});

  final SupabaseClient supabaseClient;

  // ============== TOURNAMENT METHODS ==============

  @override
  Future<TournamentModel> createTournament({
    required String name,
    required String communityId,
  }) async {
    try {
      debugPrint('📱 [TOURNAMENT API] POST /rest/v1/tournaments');
      debugPrint('📱 [TOURNAMENT API] Name: $name, Community: $communityId');
      final response = await supabaseClient
          .from('tournaments')
          .insert({
            'name': name,
            'community_id': communityId,
          })
          .select()
          .single();

      debugPrint('✅ [TOURNAMENT API] Created - ID: ${response['id']}');
      return TournamentModel.fromJson(response);
    } on PostgrestException catch (e) {
      debugPrint('❌ [TOURNAMENT API] Database error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [TOURNAMENT API] Error: $e');
      throw Exception('Error creating tournament: $e');
    }
  }

  @override
  Future<List<TournamentModel>> getTournaments(String communityId) async {
    try {
      debugPrint('📱 [TOURNAMENT API] GET /rest/v1/tournaments?community_id=eq.$communityId');
      final response = await supabaseClient
          .from('tournaments')
          .select()
          .eq('community_id', communityId)
          .order('created_at', ascending: false);

      debugPrint('✅ [TOURNAMENT API] Fetched ${(response as List).length} tournaments');
      return List<TournamentModel>.from(
        (response as List).map((json) => TournamentModel.fromJson(json)),
      );
    } on PostgrestException catch (e) {
      debugPrint('❌ [TOURNAMENT API] Database error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [TOURNAMENT API] Error: $e');
      throw Exception('Error fetching tournaments: $e');
    }
  }

  @override
  Future<TournamentModel> getTournamentById(String id) async {
    try {
      debugPrint('📱 [TOURNAMENT API] GET /rest/v1/tournaments?id=eq.$id');
      final response = await supabaseClient
          .from('tournaments')
          .select()
          .eq('id', id)
          .single();

      debugPrint('✅ [TOURNAMENT API] Fetched tournament: ${response['id']}');
      return TournamentModel.fromJson(response);
    } on PostgrestException catch (e) {
      debugPrint('❌ [TOURNAMENT API] Database error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [TOURNAMENT API] Error: $e');
      throw Exception('Error fetching tournament: $e');
    }
  }

  // ============== TEAM METHODS ==============

  @override
  Future<TeamModel> createTeam({
    required String tournamentId,
    required String name,
    required String code,
    required String captainId,
  }) async {
    try {
      debugPrint('📱 [TEAM API] POST /rest/v1/teams');
      debugPrint('📱 [TEAM API] Name: $name, Code: $code, Captain: $captainId');
      final response = await supabaseClient
          .from('teams')
          .insert({
            'tournament_id': tournamentId,
            'name': name,
            'code': code,
            'captain_id': captainId,
            'total_points': 0,
          })
          .select()
          .single();

      debugPrint('✅ [TEAM API] Created - ID: ${response['id']}');
      return TeamModel.fromJson(response);
    } on PostgrestException catch (e) {
      debugPrint('❌ [TEAM API] Database error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [TEAM API] Error: $e');
      throw Exception('Error creating team: $e');
    }
  }

  @override
  Future<List<TeamModel>> getTeamsByTournament(String tournamentId) async {
    try {
      debugPrint('📱 [TEAM API] GET /rest/v1/teams?tournament_id=eq.$tournamentId');
      final response = await supabaseClient
          .from('teams')
          .select()
          .eq('tournament_id', tournamentId)
          .order('total_points', ascending: false);

      debugPrint('✅ [TEAM API] Fetched ${(response as List).length} teams');
      return List<TeamModel>.from(
        (response as List).map((json) => TeamModel.fromJson(json)),
      );
    } on PostgrestException catch (e) {
      debugPrint('❌ [TEAM API] Database error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [TEAM API] Error: $e');
      throw Exception('Error fetching teams: $e');
    }
  }

  @override
  Future<TeamModel> getTeamById(String id) async {
    try {
      debugPrint('📱 [TEAM API] GET /rest/v1/teams?id=eq.$id');
      final response = await supabaseClient
          .from('teams')
          .select()
          .eq('id', id)
          .single();

      debugPrint('✅ [TEAM API] Fetched team: ${response['id']}');
      return TeamModel.fromJson(response);
    } on PostgrestException catch (e) {
      debugPrint('❌ [TEAM API] Database error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [TEAM API] Error: $e');
      throw Exception('Error fetching team: $e');
    }
  }

  // ============== PARTICIPANT (ROSTER) METHODS ==============

  @override
  Future<ParticipantModel> addParticipant({
    required String tournamentId,
    required String teamId,
    required String userId,
    required String poolCategory,
    required int startingRating,
  }) async {
    try {
      debugPrint('📱 [PARTICIPANT API] POST /rest/v1/participants');
      debugPrint('📱 [PARTICIPANT API] User: $userId, Team: $teamId, Pool: $poolCategory');
      final response = await supabaseClient
          .from('participants')
          .insert({
            'tournament_id': tournamentId,
            'team_id': teamId,
            'user_id': userId,
            'pool_category': poolCategory,
            'starting_rating': startingRating,
          })
          .select()
          .single();

      debugPrint('✅ [PARTICIPANT API] Added - ID: ${response['id']}');
      return ParticipantModel.fromJson(response);
    } on PostgrestException catch (e) {
      debugPrint('❌ [PARTICIPANT API] Database error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [PARTICIPANT API] Error: $e');
      throw Exception('Error adding participant: $e');
    }
  }

  @override
  Future<List<ParticipantModel>> getParticipantsByTeam(String teamId) async {
    try {
      debugPrint('📱 [PARTICIPANT API] GET /rest/v1/participants?team_id=eq.$teamId');
      final response = await supabaseClient
          .from('participants')
          .select()
          .eq('team_id', teamId)
          .order('created_at', ascending: true);

      debugPrint('✅ [PARTICIPANT API] Fetched ${(response as List).length} participants');
      return List<ParticipantModel>.from(
        (response as List).map((json) => ParticipantModel.fromJson(json)),
      );
    } on PostgrestException catch (e) {
      debugPrint('❌ [PARTICIPANT API] Database error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [PARTICIPANT API] Error: $e');
      throw Exception('Error fetching participants: $e');
    }
  }

  @override
  Future<List<ParticipantModel>> getParticipantsByTournament(String tournamentId) async {
    try {
      debugPrint('📱 [PARTICIPANT API] GET /rest/v1/participants?tournament_id=eq.$tournamentId');
      final response = await supabaseClient
          .from('participants')
          .select()
          .eq('tournament_id', tournamentId)
          .order('pool_category', ascending: true);

      debugPrint('✅ [PARTICIPANT API] Fetched ${(response as List).length} all participants');
      return List<ParticipantModel>.from(
        (response as List).map((json) => ParticipantModel.fromJson(json)),
      );
    } on PostgrestException catch (e) {
      debugPrint('❌ [PARTICIPANT API] Database error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [PARTICIPANT API] Error: $e');
      throw Exception('Error fetching participants: $e');
    }
  }
}
