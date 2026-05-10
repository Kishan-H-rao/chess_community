import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/game_entity.dart';
import '../../domain/repositories/game_repository.dart';
import '../datasources/game_remote_data_source.dart';

class GameRepositoryImpl implements IGameRepository {
  GameRepositoryImpl({required this.remoteDataSource});

  final IGameRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, GameEntity>> submitGameResult({
    required String gameId,
    required int scoreA,
    required int scoreB,
  }) async {
    try {
      final result = await remoteDataSource.submitGameResult(
        gameId: gameId,
        scoreA: scoreA,
        scoreB: scoreB,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<GameEntity>>> getGamesByTournament(
      String tournamentId) async {
    try {
      final result = await remoteDataSource.getGamesByTournament(tournamentId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
