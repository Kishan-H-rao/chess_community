import 'package:equatable/equatable.dart';
import '../../domain/entities/community_entity.dart';

abstract class CommunityState extends Equatable {
  const CommunityState();

  @override
  List<Object?> get props => [];
}

class CommunityInitial extends CommunityState {
  const CommunityInitial();
}

class CommunityLoading extends CommunityState {
  const CommunityLoading();
}

class CommunityCreated extends CommunityState {
  const CommunityCreated({required this.community});

  final CommunityEntity community;

  @override
  List<Object?> get props => [community];
}

class CommunitiesLoaded extends CommunityState {
  const CommunitiesLoaded({required this.communities});

  final List<CommunityEntity> communities;

  @override
  List<Object?> get props => [communities];
}

class CommunityJoined extends CommunityState {
  const CommunityJoined();
}

class CommunityFailure extends CommunityState {
  const CommunityFailure({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}
