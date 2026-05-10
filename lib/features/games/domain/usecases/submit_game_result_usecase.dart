import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/game_entity.dart';
import '../repositories/game_repository.dart';

class SubmitGameResultUseCase {
  SubmitGameResultUseCase({required this.repository});

  final IGameRepository repository;

  Future<Either<Failure, GameEntity>> call({
    required String gameId,
    required int scoreA,
    required int scoreB,
  }) =>
      repository.submitGameResult(
        gameId: gameId,
        scoreA: scoreA,
        scoreB: scoreB,
      );
}
