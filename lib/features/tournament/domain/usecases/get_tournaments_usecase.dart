import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/tournament_entity.dart';
import '../repositories/tournament_repository.dart';

class GetTournamentsUseCase {
  GetTournamentsUseCase({required this.repository});

  final ITournamentRepository repository;

  Future<Either<Failure, List<TournamentEntity>>> call(
    String communityId,
  ) =>
      repository.getTournaments(communityId);
}
