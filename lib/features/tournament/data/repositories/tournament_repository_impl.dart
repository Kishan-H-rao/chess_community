import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/tournament_entity.dart';
import '../../domain/entities/team_entity.dart';
import '../../domain/entities/participant_entity.dart';
import '../../domain/repositories/tournament_repository.dart';
import '../datasources/tournament_remote_data_source.dart';

class TournamentRepositoryImpl implements ITournamentRepository {
  TournamentRepositoryImpl({required this.remoteDataSource});

  final ITournamentRemoteDataSource remoteDataSource;

  // ============== TOURNAMENT METHODS ==============

  @override
  Future<Either<Failure, TournamentEntity>> createTournament({
    required String name,
    required String communityId,
  }) async {
    try {
      final result = await remoteDataSource.createTournament(
        name: name,
        communityId: communityId,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TournamentEntity>>> getTournaments(
      String communityId) async {
    try {
      final result = await remoteDataSource.getTournaments(communityId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, TournamentEntity>> getTournamentById(
      String id) async {
    try {
      final result = await remoteDataSource.getTournamentById(id);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // ============== TEAM METHODS ==============

  @override
  Future<Either<Failure, TeamEntity>> createTeam({
    required String tournamentId,
    required String name,
    required String code,
    required String captainId,
  }) async {
    try {
      final result = await remoteDataSource.createTeam(
        tournamentId: tournamentId,
        name: name,
        code: code,
        captainId: captainId,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TeamEntity>>> getTeamsByTournament(
      String tournamentId) async {
    try {
      final result = await remoteDataSource.getTeamsByTournament(tournamentId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, TeamEntity>> getTeamById(String id) async {
    try {
      final result = await remoteDataSource.getTeamById(id);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // ============== PARTICIPANT METHODS ==============

  @override
  Future<Either<Failure, ParticipantEntity>> addParticipant({
    required String tournamentId,
    required String teamId,
    required String userId,
    required String poolCategory,
    required int startingRating,
  }) async {
    try {
      final result = await remoteDataSource.addParticipant(
        tournamentId: tournamentId,
        teamId: teamId,
        userId: userId,
        poolCategory: poolCategory,
        startingRating: startingRating,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ParticipantEntity>>> getParticipantsByTeam(
      String teamId) async {
    try {
      final result = await remoteDataSource.getParticipantsByTeam(teamId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ParticipantEntity>>> getParticipantsByTournament(
      String tournamentId) async {
    try {
      final result = await remoteDataSource.getParticipantsByTournament(tournamentId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
