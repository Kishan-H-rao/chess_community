import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';
import '../../data/datasources/game_remote_data_source.dart';
import 'leaderboard_state.dart';

class LeaderboardCubit extends Cubit<LeaderboardState> {
  LeaderboardCubit({required this.remoteDataSource})
      : super(const LeaderboardInitial());

  final IGameRemoteDataSource remoteDataSource;

  Future<void> fetchLeaderboard(String tournamentId) async {
    emit(const LeaderboardLoading());
    try {
      final standings = await remoteDataSource.getLeaderboard(tournamentId);
      debugPrint('✅ Leaderboard fetched: ${standings.length} teams');
      emit(LeaderboardLoaded(standings: standings));
    } catch (e) {
      debugPrint('❌ Error fetching leaderboard: $e');
      emit(LeaderboardFailure(message: e.toString()));
    }
  }
}
