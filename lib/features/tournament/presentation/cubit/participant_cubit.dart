import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';
import '../../domain/usecases/participant_usecases.dart';
import 'participant_state.dart';

class ParticipantCubit extends Cubit<ParticipantState> {
  ParticipantCubit({
    required this.addParticipantUseCase,
    required this.getParticipantsByTeamUseCase,
    required this.getParticipantsByTournamentUseCase,
  }) : super(const ParticipantInitial());

  final AddParticipantUseCase addParticipantUseCase;
  final GetParticipantsByTeamUseCase getParticipantsByTeamUseCase;
  final GetParticipantsByTournamentUseCase getParticipantsByTournamentUseCase;

  Future<void> addParticipant({
    required String tournamentId,
    required String teamId,
    required String userId,
    required String poolCategory,
    required int startingRating,
  }) async {
    emit(const ParticipantLoading());
    final result = await addParticipantUseCase(
      tournamentId: tournamentId,
      teamId: teamId,
      userId: userId,
      poolCategory: poolCategory,
      startingRating: startingRating,
    );
    result.fold(
      (failure) => emit(ParticipantFailure(message: failure.message)),
      (participant) {
        debugPrint('✅ Participant added: ${participant.userId}');
        emit(ParticipantAdded(participant: participant));
      },
    );
  }

  Future<void> fetchParticipantsByTeam(String teamId) async {
    emit(const ParticipantLoading());
    final result = await getParticipantsByTeamUseCase(teamId);
    result.fold(
      (failure) => emit(ParticipantFailure(message: failure.message)),
      (participants) {
        debugPrint('✅ Fetched ${participants.length} team participants');
        emit(ParticipantsLoaded(participants: participants));
      },
    );
  }

  Future<void> fetchParticipantsByTournament(String tournamentId) async {
    emit(const ParticipantLoading());
    final result = await getParticipantsByTournamentUseCase(tournamentId);
    result.fold(
      (failure) => emit(ParticipantFailure(message: failure.message)),
      (participants) {
        debugPrint('✅ Fetched ${participants.length} tournament participants');
        emit(ParticipantsLoaded(participants: participants));
      },
    );
  }
}
