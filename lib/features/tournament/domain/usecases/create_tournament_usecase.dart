import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/tournament_entity.dart';
import '../repositories/tournament_repository.dart';

class CreateTournamentUseCase {
  CreateTournamentUseCase({required this.repository});

  final ITournamentRepository repository;

  Future<Either<Failure, TournamentEntity>> call({
    required String name,
    required String communityId,
  }) =>
      repository.createTournament(name: name, communityId: communityId);
}
