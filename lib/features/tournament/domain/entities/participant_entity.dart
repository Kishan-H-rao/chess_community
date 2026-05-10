class ParticipantEntity {
  final String id;
  final String tournamentId;
  final String teamId;
  final String userId;
  final String poolCategory;
  final int startingRating;
  final DateTime createdAt;

  ParticipantEntity({
    required this.id,
    required this.tournamentId,
    required this.teamId,
    required this.userId,
    required this.poolCategory,
    required this.startingRating,
    required this.createdAt,
  });
}
