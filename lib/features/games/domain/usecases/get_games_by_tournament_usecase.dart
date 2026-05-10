import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/game_entity.dart';
import '../repositories/game_repository.dart';

class GetGamesByTournamentUseCase {
  GetGamesByTournamentUseCase({required this.repository});

  final IGameRepository repository;

  Future<Either<Failure, List<GameEntity>>> call(String tournamentId) =>
      repository.getGamesByTournament(tournamentId);
}
