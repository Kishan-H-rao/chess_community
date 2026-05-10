// lib/features/tournament/domain/entities/tournament_entity.dart
import 'package:equatable/equatable.dart';

class TournamentEntity extends Equatable {
  const TournamentEntity({
    required this.id,
    required this.name,
    required this.communityId,
    required this.createdAt,
  });

  final String id;
  final String name;
  final String communityId;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, name, communityId, createdAt];
}
