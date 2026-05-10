import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failures.dart';
import '../../domain/entities/team_entity.dart';
import '../../domain/repositories/tournament_repository.dart';

class CreateTeamUseCase {
  final ITournamentRepository repository;

  CreateTeamUseCase({required this.repository});

  Future<Either<Failure, TeamEntity>> call({
    required String tournamentId,
    required String name,
    required String code,
    required String captainId,
  }) async {
    return await repository.createTeam(
      tournamentId: tournamentId,
      name: name,
      code: code,
      captainId: captainId,
    );
  }
}

class GetTeamsByTournamentUseCase {
  final ITournamentRepository repository;

  GetTeamsByTournamentUseCase({required this.repository});

  Future<Either<Failure, List<TeamEntity>>> call(String tournamentId) async {
    return await repository.getTeamsByTournament(tournamentId);
  }
}

class GetTeamByIdUseCase {
  final ITournamentRepository repository;

  GetTeamByIdUseCase({required this.repository});

  Future<Either<Failure, TeamEntity>> call(String teamId) async {
    return await repository.getTeamById(teamId);
  }
}
