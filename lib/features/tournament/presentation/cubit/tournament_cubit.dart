import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/create_tournament_usecase.dart';
import '../../domain/usecases/get_tournaments_usecase.dart';
import 'tournament_state.dart';

class TournamentCubit extends Cubit<TournamentState> {
  TournamentCubit({
    required this.createTournamentUseCase,
    required this.getTournamentsUseCase,
  }) : super(const TournamentInitial());

  final CreateTournamentUseCase createTournamentUseCase;
  final GetTournamentsUseCase getTournamentsUseCase;

  Future<void> createTournament({
    required String name,
    required String communityId,
  }) async {
    emit(const TournamentLoading());
    final result = await createTournamentUseCase.call(
      name: name,
      communityId: communityId,
    );
    result.fold(
      (failure) => emit(TournamentFailure(message: failure.message)),
      (tournament) => emit(TournamentCreated(tournament: tournament)),
    );
  }

  Future<void> fetchTournaments(String communityId) async {
    emit(const TournamentLoading());
    final result = await getTournamentsUseCase.call(communityId);
    result.fold(
      (failure) => emit(TournamentFailure(message: failure.message)),
      (tournaments) => emit(TournamentsLoaded(tournaments: tournaments)),
    );
  }
}
