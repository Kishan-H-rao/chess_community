import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/game_model.dart';

abstract class IGameRemoteDataSource {
  // Games/Scores
  Future<GameModel> submitGameResult({
    required String gameId,
    required int scoreA,
    required int scoreB,
    String? gameLink,
  });

  Future<List<GameModel>> getGamesByTournament(String tournamentId);

  // Leaderboard
  Future<List<Map<String, dynamic>>> getLeaderboard(String tournamentId);
}

class GameRemoteDataSourceImpl implements IGameRemoteDataSource {
  GameRemoteDataSourceImpl({required this.supabaseClient});

  final SupabaseClient supabaseClient;

  @override
  Future<GameModel> submitGameResult({
    required String gameId,
    required int scoreA,
    required int scoreB,
    String? gameLink,
  }) async {
    try {
      debugPrint('📱 [GAME API] PATCH /rest/v1/individual_games?id=eq.$gameId');
      debugPrint('📱 [GAME API] Scores: $scoreA - $scoreB');
      final updateData = {
        'score_a': scoreA,
        'score_b': scoreB,
        'status': 'completed',
      };
      if (gameLink != null) {
        updateData['game_link'] = gameLink;
      }
      
      final response = await supabaseClient
          .from('individual_games')
          .update(updateData)
          .eq('id', gameId)
          .select()
          .single();

      debugPrint('✅ [GAME API] Score submitted for game: $gameId');
      return GameModel.fromJson(response);
    } on PostgrestException catch (e) {
      debugPrint('❌ [GAME API] Database error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [GAME API] Error: $e');
      throw Exception('Error submitting game result: $e');
    }
  }

  @override
  Future<List<GameModel>> getGamesByTournament(String tournamentId) async {
    try {
      debugPrint('📱 [GAME API] GET /rest/v1/individual_games?tournament_id=eq.$tournamentId');
      final response = await supabaseClient
          .from('individual_games')
          .select()
          .eq('tournament_id', tournamentId)
          .order('created_at', ascending: false);

      debugPrint('✅ [GAME API] Fetched ${(response as List).length} games');
      return List<GameModel>.from(
        (response as List).map((json) => GameModel.fromJson(json)),
      );
    } on PostgrestException catch (e) {
      debugPrint('❌ [GAME API] Database error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [GAME API] Error: $e');
      throw Exception('Error fetching games: $e');
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getLeaderboard(String tournamentId) async {
    try {
      debugPrint('📱 [LEADERBOARD API] GET /rest/v1/teams?tournament_id=eq.$tournamentId&order=total_points.desc');
      final response = await supabaseClient
          .from('teams')
          .select()
          .eq('tournament_id', tournamentId)
          .order('total_points', ascending: false);

      debugPrint('✅ [LEADERBOARD API] Fetched ${(response as List).length} teams standings');
      return List<Map<String, dynamic>>.from(response as List);
    } on PostgrestException catch (e) {
      debugPrint('❌ [LEADERBOARD API] Database error: ${e.message}');
      throw Exception('Database error: ${e.message}');
    } catch (e) {
      debugPrint('❌ [LEADERBOARD API] Error: $e');
      throw Exception('Error fetching leaderboard: $e');
    }
  }
}
