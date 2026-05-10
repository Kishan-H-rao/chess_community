// lib/features/games/domain/repositories/game_repository.dart
import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failures.dart';
import '../entities/game_entity.dart';

abstract class IGameRepository {
  Future<Either<Failure, GameEntity>> submitGameResult({
    required String gameId,
    required int scoreA,
    required int scoreB,
  });

  Future<Either<Failure, List<GameEntity>>> getGamesByTournament(
    String tournamentId,
  );
}
