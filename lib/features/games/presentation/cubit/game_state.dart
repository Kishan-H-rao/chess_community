import 'package:equatable/equatable.dart';
import '../../domain/entities/game_entity.dart';

abstract class GameState extends Equatable {
  const GameState();

  @override
  List<Object?> get props => [];
}

class GameInitial extends GameState {
  const GameInitial();
}

class GameLoading extends GameState {
  const GameLoading();
}

class GameResultSubmitted extends GameState {
  const GameResultSubmitted({required this.game});

  final GameEntity game;

  @override
  List<Object?> get props => [game];
}

class GamesLoaded extends GameState {
  const GamesLoaded({required this.games});

  final List<GameEntity> games;

  @override
  List<Object?> get props => [games];
}

class GameFailure extends GameState {
  const GameFailure({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}
