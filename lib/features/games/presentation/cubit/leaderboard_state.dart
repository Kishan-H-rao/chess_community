import 'package:equatable/equatable.dart';

abstract class LeaderboardState extends Equatable {
  const LeaderboardState();

  @override
  List<Object?> get props => [];
}

class LeaderboardInitial extends LeaderboardState {
  const LeaderboardInitial();
}

class LeaderboardLoading extends LeaderboardState {
  const LeaderboardLoading();
}

class LeaderboardLoaded extends LeaderboardState {
  final List<Map<String, dynamic>> standings;

  const LeaderboardLoaded({required this.standings});

  @override
  List<Object?> get props => [standings];
}

class LeaderboardFailure extends LeaderboardState {
  final String message;

  const LeaderboardFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
