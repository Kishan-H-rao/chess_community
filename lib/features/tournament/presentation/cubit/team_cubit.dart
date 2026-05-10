import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';
import '../../domain/usecases/team_usecases.dart';
import 'team_state.dart';

class TeamCubit extends Cubit<TeamState> {
  TeamCubit({
    required this.createTeamUseCase,
    required this.getTeamsByTournamentUseCase,
    required this.getTeamByIdUseCase,
  }) : super(const TeamInitial());

  final CreateTeamUseCase createTeamUseCase;
  final GetTeamsByTournamentUseCase getTeamsByTournamentUseCase;
  final GetTeamByIdUseCase getTeamByIdUseCase;

  Future<void> createTeam({
    required String tournamentId,
    required String name,
    required String code,
    required String captainId,
  }) async {
    emit(const TeamLoading());
    final result = await createTeamUseCase(
      tournamentId: tournamentId,
      name: name,
      code: code,
      captainId: captainId,
    );
    result.fold(
      (failure) => emit(TeamFailure(message: failure.message)),
      (team) {
        debugPrint('✅ Team created: ${team.name}');
        emit(TeamCreated(team: team));
      },
    );
  }

  Future<void> fetchTeamsByTournament(String tournamentId) async {
    emit(const TeamLoading());
    final result = await getTeamsByTournamentUseCase(tournamentId);
    result.fold(
      (failure) => emit(TeamFailure(message: failure.message)),
      (teams) {
        debugPrint('✅ Fetched ${teams.length} teams');
        emit(TeamsLoaded(teams: teams));
      },
    );
  }

  Future<void> fetchTeamById(String teamId) async {
    emit(const TeamLoading());
    final result = await getTeamByIdUseCase(teamId);
    result.fold(
      (failure) => emit(TeamFailure(message: failure.message)),
      (team) {
        debugPrint('✅ Fetched team: ${team.name}');
        emit(TeamLoaded(team: team));
      },
    );
  }
}
