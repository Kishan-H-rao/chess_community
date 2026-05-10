class TeamEntity {
  final String id;
  final String tournamentId;
  final String name;
  final String code;
  final String captainId;
  final int totalPoints;
  final DateTime createdAt;

  TeamEntity({
    required this.id,
    required this.tournamentId,
    required this.name,
    required this.code,
    required this.captainId,
    required this.totalPoints,
    required this.createdAt,
  });
}
