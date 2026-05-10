import 'package:equatable/equatable.dart';
import '../../domain/entities/tournament_entity.dart';

abstract class TournamentState extends Equatable {
  const TournamentState();

  @override
  List<Object?> get props => [];
}

class TournamentInitial extends TournamentState {
  const TournamentInitial();
}

class TournamentLoading extends TournamentState {
  const TournamentLoading();
}

class TournamentCreated extends TournamentState {
  const TournamentCreated({required this.tournament});

  final TournamentEntity tournament;

  @override
  List<Object?> get props => [tournament];
}

class TournamentsLoaded extends TournamentState {
  const TournamentsLoaded({required this.tournaments});

  final List<TournamentEntity> tournaments;

  @override
  List<Object?> get props => [tournaments];
}

class TournamentFailure extends TournamentState {
  const TournamentFailure({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}
