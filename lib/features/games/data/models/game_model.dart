import '../../domain/entities/game_entity.dart';

class GameModel extends GameEntity {
  const GameModel({
    required super.id,
    required super.tournamentId,
    required super.playerAId,
    required super.playerBId,
    required super.status,
    required super.createdAt,
    super.scoreA,
    super.scoreB,
  });

  factory GameModel.fromJson(Map<String, dynamic> json) => GameModel(
        id: json['id'] as String,
        tournamentId: json['tournament_id'] as String,
        playerAId: json['player_a_id'] as String,
        playerBId: json['player_b_id'] as String,
        status: json['status'] as String,
        scoreA: json['score_a'] as int?,
        scoreB: json['score_b'] as int?,
        createdAt: DateTime.parse(json['created_at'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'tournament_id': tournamentId,
        'player_a_id': playerAId,
        'player_b_id': playerBId,
        'status': status,
        'score_a': scoreA,
        'score_b': scoreB,
        'created_at': createdAt.toIso8601String(),
      };
}
