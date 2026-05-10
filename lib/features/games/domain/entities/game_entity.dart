// lib/features/games/domain/entities/game_entity.dart
import 'package:equatable/equatable.dart';

class GameEntity extends Equatable {
  const GameEntity({
    required this.id,
    required this.tournamentId,
    required this.playerAId,
    required this.playerBId,
    required this.status,
    required this.createdAt,
    this.scoreA,
    this.scoreB,
  });

  final String id;
  final String tournamentId;
  final String playerAId;
  final String playerBId;
  final String status;
  final int? scoreA;
  final int? scoreB;
  final DateTime createdAt;

  @override
  List<Object?> get props => [
        id,
        tournamentId,
        playerAId,
        playerBId,
        status,
        scoreA,
        scoreB,
        createdAt,
      ];
}
