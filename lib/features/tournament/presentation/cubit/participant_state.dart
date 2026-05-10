import 'package:equatable/equatable.dart';
import '../../domain/entities/participant_entity.dart';

abstract class ParticipantState extends Equatable {
  const ParticipantState();

  @override
  List<Object?> get props => [];
}

class ParticipantInitial extends ParticipantState {
  const ParticipantInitial();
}

class ParticipantLoading extends ParticipantState {
  const ParticipantLoading();
}

class ParticipantAdded extends ParticipantState {
  final ParticipantEntity participant;

  const ParticipantAdded({required this.participant});

  @override
  List<Object?> get props => [participant];
}

class ParticipantsLoaded extends ParticipantState {
  final List<ParticipantEntity> participants;

  const ParticipantsLoaded({required this.participants});

  @override
  List<Object?> get props => [participants];
}

class ParticipantFailure extends ParticipantState {
  final String message;

  const ParticipantFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
