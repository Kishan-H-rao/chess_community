import 'package:equatable/equatable.dart';
import '../../domain/entities/team_entity.dart';

abstract class TeamState extends Equatable {
  const TeamState();

  @override
  List<Object?> get props => [];
}

class TeamInitial extends TeamState {
  const TeamInitial();
}

class TeamLoading extends TeamState {
  const TeamLoading();
}

class TeamCreated extends TeamState {
  final TeamEntity team;

  const TeamCreated({required this.team});

  @override
  List<Object?> get props => [team];
}

class TeamsLoaded extends TeamState {
  final List<TeamEntity> teams;

  const TeamsLoaded({required this.teams});

  @override
  List<Object?> get props => [teams];
}

class TeamLoaded extends TeamState {
  final TeamEntity team;

  const TeamLoaded({required this.team});

  @override
  List<Object?> get props => [team];
}

class TeamFailure extends TeamState {
  final String message;

  const TeamFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
