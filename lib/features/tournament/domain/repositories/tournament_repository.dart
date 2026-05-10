// lib/features/tournament/domain/repositories/tournament_repository.dart
import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failures.dart';
import '../entities/tournament_entity.dart';
import '../entities/team_entity.dart';
import '../entities/participant_entity.dart';

abstract class ITournamentRepository {
  // Tournament
  Future<Either<Failure, TournamentEntity>> createTournament({
    required String name,
    required String communityId,
  });

  Future<Either<Failure, List<TournamentEntity>>> getTournaments(
    String communityId,
  );

  Future<Either<Failure, TournamentEntity>> getTournamentById(String id);

  // Team
  Future<Either<Failure, TeamEntity>> createTeam({
    required String tournamentId,
    required String name,
    required String code,
    required String captainId,
  });

  Future<Either<Failure, List<TeamEntity>>> getTeamsByTournament(String tournamentId);

  Future<Either<Failure, TeamEntity>> getTeamById(String id);

  // Participant
  Future<Either<Failure, ParticipantEntity>> addParticipant({
    required String tournamentId,
    required String teamId,
    required String userId,
    required String poolCategory,
    required int startingRating,
  });

  Future<Either<Failure, List<ParticipantEntity>>> getParticipantsByTeam(String teamId);

  Future<Either<Failure, List<ParticipantEntity>>> getParticipantsByTournament(String tournamentId);
}
