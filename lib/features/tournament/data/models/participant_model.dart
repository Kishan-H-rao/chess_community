import '../../domain/entities/participant_entity.dart';

class ParticipantModel extends ParticipantEntity {
  ParticipantModel({
    required String id,
    required String tournamentId,
    required String teamId,
    required String userId,
    required String poolCategory,
    required int startingRating,
    required DateTime createdAt,
  }) : super(
    id: id,
    tournamentId: tournamentId,
    teamId: teamId,
    userId: userId,
    poolCategory: poolCategory,
    startingRating: startingRating,
    createdAt: createdAt,
  );

  factory ParticipantModel.fromJson(Map<String, dynamic> json) {
    return ParticipantModel(
      id: json['id'] as String,
      tournamentId: json['tournament_id'] as String,
      teamId: json['team_id'] as String,
      userId: json['user_id'] as String,
      poolCategory: json['pool_category'] as String,
      startingRating: json['starting_rating'] as int? ?? 0,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'tournament_id': tournamentId,
    'team_id': teamId,
    'user_id': userId,
    'pool_category': poolCategory,
    'starting_rating': startingRating,
    'created_at': createdAt.toIso8601String(),
  };
}
