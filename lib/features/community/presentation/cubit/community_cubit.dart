import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/create_community_usecase.dart';
import '../../domain/usecases/get_communities_usecase.dart';
import '../../domain/usecases/join_community_usecase.dart';
import 'community_state.dart';

class CommunityCubit extends Cubit<CommunityState> {
  CommunityCubit({
    required this.createCommunityUseCase,
    required this.getCommunitiesUseCase,
    required this.joinCommunityUseCase,
  }) : super(const CommunityInitial());

  final CreateCommunityUseCase createCommunityUseCase;
  final GetCommunitiesUseCase getCommunitiesUseCase;
  final JoinCommunityUseCase joinCommunityUseCase;

  Future<void> createCommunity({
    required String name,
    required String slug,
  }) async {
    emit(const CommunityLoading());
    final result = await createCommunityUseCase.call(
      name: name,
      slug: slug,
    );
    result.fold(
      (failure) => emit(CommunityFailure(message: failure.message)),
      (community) => emit(CommunityCreated(community: community)),
    );
  }

  Future<void> fetchCommunities() async {
    emit(const CommunityLoading());
    final result = await getCommunitiesUseCase.call();
    result.fold(
      (failure) => emit(CommunityFailure(message: failure.message)),
      (communities) => emit(CommunitiesLoaded(communities: communities)),
    );
  }

  Future<void> joinCommunity({
    required String communityId,
    required String userId,
  }) async {
    emit(const CommunityLoading());
    final result = await joinCommunityUseCase.call(
      communityId: communityId,
      userId: userId,
    );
    result.fold(
      (failure) => emit(CommunityFailure(message: failure.message)),
      (_) => emit(const CommunityJoined()),
    );
  }
}
