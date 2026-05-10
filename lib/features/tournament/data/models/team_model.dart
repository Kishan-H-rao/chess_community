import '../../domain/entities/team_entity.dart';

class TeamModel extends TeamEntity {
  TeamModel({
    required String id,
    required String tournamentId,
    required String name,
    required String code,
    required String captainId,
    required int totalPoints,
    required DateTime createdAt,
  }) : super(
    id: id,
    tournamentId: tournamentId,
    name: name,
    code: code,
    captainId: captainId,
    totalPoints: totalPoints,
    createdAt: createdAt,
  );

  factory TeamModel.fromJson(Map<String, dynamic> json) {
    return TeamModel(
      id: json['id'] as String,
      tournamentId: json['tournament_id'] as String,
      name: json['name'] as String,
      code: json['code'] as String,
      captainId: json['captain_id'] as String,
      totalPoints: json['total_points'] as int? ?? 0,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'tournament_id': tournamentId,
    'name': name,
    'code': code,
    'captain_id': captainId,
    'total_points': totalPoints,
    'created_at': createdAt.toIso8601String(),
  };
}
