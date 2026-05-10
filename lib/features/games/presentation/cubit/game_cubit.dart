import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_games_by_tournament_usecase.dart';
import '../../domain/usecases/submit_game_result_usecase.dart';
import 'game_state.dart';

class GameCubit extends Cubit<GameState> {
  GameCubit({
    required this.submitGameResultUseCase,
    required this.getGamesByTournamentUseCase,
  }) : super(const GameInitial());

  final SubmitGameResultUseCase submitGameResultUseCase;
  final GetGamesByTournamentUseCase getGamesByTournamentUseCase;

  Future<void> submitGameResult({
    required String gameId,
    required int scoreA,
    required int scoreB,
  }) async {
    emit(const GameLoading());
    final result = await submitGameResultUseCase.call(
      gameId: gameId,
      scoreA: scoreA,
      scoreB: scoreB,
    );
    result.fold(
      (failure) => emit(GameFailure(message: failure.message)),
      (game) => emit(GameResultSubmitted(game: game)),
    );
  }

  Future<void> fetchGamesByTournament(String tournamentId) async {
    emit(const GameLoading());
    final result = await getGamesByTournamentUseCase.call(tournamentId);
    result.fold(
      (failure) => emit(GameFailure(message: failure.message)),
      (games) => emit(GamesLoaded(games: games)),
    );
  }
}
