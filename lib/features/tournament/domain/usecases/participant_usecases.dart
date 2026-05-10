import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failures.dart';
import '../../domain/entities/participant_entity.dart';
import '../../domain/repositories/tournament_repository.dart';

class AddParticipantUseCase {
  final ITournamentRepository repository;

  AddParticipantUseCase({required this.repository});

  Future<Either<Failure, ParticipantEntity>> call({
    required String tournamentId,
    required String teamId,
    required String userId,
    required String poolCategory,
    required int startingRating,
  }) async {
    return await repository.addParticipant(
      tournamentId: tournamentId,
      teamId: teamId,
      userId: userId,
      poolCategory: poolCategory,
      startingRating: startingRating,
    );
  }
}

class GetParticipantsByTeamUseCase {
  final ITournamentRepository repository;

  GetParticipantsByTeamUseCase({required this.repository});

  Future<Either<Failure, List<ParticipantEntity>>> call(String teamId) async {
    return await repository.getParticipantsByTeam(teamId);
  }
}

class GetParticipantsByTournamentUseCase {
  final ITournamentRepository repository;

  GetParticipantsByTournamentUseCase({required this.repository});

  Future<Either<Failure, List<ParticipantEntity>>> call(String tournamentId) async {
    return await repository.getParticipantsByTournament(tournamentId);
  }
}
