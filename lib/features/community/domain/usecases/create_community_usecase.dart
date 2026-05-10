// lib/features/community/domain/usecases/create_community_usecase.dart
import 'package:dartz/dartz.dart';
import '../../../../../core/errors/failures.dart';
import '../entities/community_entity.dart';
import '../repositories/community_repository.dart';

class CreateCommunityUseCase {
  CreateCommunityUseCase({required this.repository});

  final ICommunityRepository repository;

  Future<Either<Failure, CommunityEntity>> call({
    required String name,
    required String slug,
  }) =>
      repository.createCommunity(name: name, slug: slug);
}
