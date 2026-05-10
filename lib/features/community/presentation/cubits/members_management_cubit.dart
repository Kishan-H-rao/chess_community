import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../domain/entities/community_membership_entity.dart';
import '../../domain/usecases/community_membership_usecases.dart';

// ============ Pending Requests State ============
abstract class PendingRequestsState extends Equatable {
  const PendingRequestsState();

  @override
  List<Object?> get props => [];
}

class PendingRequestsInitial extends PendingRequestsState {
  const PendingRequestsInitial();
}

class PendingRequestsLoading extends PendingRequestsState {
  const PendingRequestsLoading();
}

class PendingRequestsLoaded extends PendingRequestsState {
  final List<MemberDetailEntity> requests;

  const PendingRequestsLoaded({required this.requests});

  @override
  List<Object?> get props => [requests];
}

class PendingRequestsEmpty extends PendingRequestsState {
  const PendingRequestsEmpty();
}

class PendingRequestsFailure extends PendingRequestsState {
  final String message;

  const PendingRequestsFailure({required this.message});

  @override
  List<Object?> get props => [message];
}

// ============ Member Action State ============
abstract class MemberActionState extends Equatable {
  const MemberActionState();

  @override
  List<Object?> get props => [];
}

class MemberActionInitial extends MemberActionState {
  const MemberActionInitial();
}

class MemberActionLoading extends MemberActionState {
  const MemberActionLoading();
}

class MemberActionSuccess extends MemberActionState {
  final String message;

  const MemberActionSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

class MemberActionFailure extends MemberActionState {
  final String message;

  const MemberActionFailure({required this.message});

  @override
  List<Object?> get props => [message];
}

// ============ Pending Requests Cubit ============
class PendingRequestsCubit extends Cubit<PendingRequestsState> {
  PendingRequestsCubit() : super(const PendingRequestsInitial());

  final _getPendingRequestsUseCase = GetIt.I<GetPendingRequestsUseCase>();
  final _listenToPendingRequestsUseCase = GetIt.I<ListenToPendingRequestsUseCase>();

  Future<void> fetchPendingRequests({required String communityId}) async {
    emit(const PendingRequestsLoading());
    final result = await _getPendingRequestsUseCase(communityId: communityId);

    result.fold(
      (failure) {
        debugPrint('❌ [PENDING REQUESTS CUBIT] Fetch failed: ${failure.message}');
        emit(PendingRequestsFailure(message: failure.message));
      },
      (requests) {
        debugPrint('✅ [PENDING REQUESTS CUBIT] Fetched ${requests.length} requests');
        if (requests.isEmpty) {
          emit(const PendingRequestsEmpty());
        } else {
          emit(PendingRequestsLoaded(requests: requests));
        }
      },
    );
  }

  void listenToPendingRequests({required String communityId}) {
    debugPrint('📡 [PENDING REQUESTS CUBIT] Listening to pending requests');
    _listenToPendingRequestsUseCase(communityId: communityId).listen(
      (result) {
        result.fold(
          (failure) {
            debugPrint('❌ [PENDING REQUESTS CUBIT] Stream error: ${failure.message}');
            emit(PendingRequestsFailure(message: failure.message));
          },
          (requests) {
            debugPrint('📡 [PENDING REQUESTS CUBIT] Updated: ${requests.length} requests');
            if (requests.isEmpty) {
              emit(const PendingRequestsEmpty());
            } else {
              emit(PendingRequestsLoaded(requests: requests));
            }
          },
        );
      },
      onError: (error) {
        debugPrint('❌ [PENDING REQUESTS CUBIT] Stream error: $error');
        emit(PendingRequestsFailure(message: error.toString()));
      },
    );
  }
}

// ============ Member Actions Cubit ============
class MemberActionsCubit extends Cubit<MemberActionState> {
  MemberActionsCubit() : super(const MemberActionInitial());

  final _approveMemberUseCase = GetIt.I<ApproveMemberUseCase>();
  final _rejectMemberUseCase = GetIt.I<RejectMemberUseCase>();
  final _removeMemberUseCase = GetIt.I<RemoveMemberUseCase>();

  Future<void> approveMember({
    required String membershipId,
    required String approverUserId,
  }) async {
    emit(const MemberActionLoading());
    final result = await _approveMemberUseCase(
      membershipId: membershipId,
      approverUserId: approverUserId,
    );

    result.fold(
      (failure) {
        debugPrint('❌ [MEMBER ACTIONS CUBIT] Approve failed: ${failure.message}');
        emit(MemberActionFailure(message: failure.message));
      },
      (_) {
        debugPrint('✅ [MEMBER ACTIONS CUBIT] Member approved');
        emit(const MemberActionSuccess(message: 'Member approved successfully'));
      },
    );
  }

  Future<void> rejectMember({
    required String membershipId,
    required String approverUserId,
  }) async {
    emit(const MemberActionLoading());
    final result = await _rejectMemberUseCase(
      membershipId: membershipId,
      approverUserId: approverUserId,
    );

    result.fold(
      (failure) {
        debugPrint('❌ [MEMBER ACTIONS CUBIT] Reject failed: ${failure.message}');
        emit(MemberActionFailure(message: failure.message));
      },
      (_) {
        debugPrint('✅ [MEMBER ACTIONS CUBIT] Member rejected');
        emit(const MemberActionSuccess(message: 'Member rejected successfully'));
      },
    );
  }

  Future<void> removeMember({required String membershipId}) async {
    emit(const MemberActionLoading());
    final result = await _removeMemberUseCase(membershipId: membershipId);

    result.fold(
      (failure) {
        debugPrint('❌ [MEMBER ACTIONS CUBIT] Remove failed: ${failure.message}');
        emit(MemberActionFailure(message: failure.message));
      },
      (_) {
        debugPrint('✅ [MEMBER ACTIONS CUBIT] Member removed');
        emit(const MemberActionSuccess(message: 'Member removed successfully'));
      },
    );
  }

  void reset() {
    emit(const MemberActionInitial());
  }
}

// ============ Members List State (for displaying all members) ============
abstract class MembersListState extends Equatable {
  const MembersListState();

  @override
  List<Object?> get props => [];
}

class MembersListInitial extends MembersListState {
  const MembersListInitial();
}

class MembersListLoading extends MembersListState {
  const MembersListLoading();
}

class MembersListLoaded extends MembersListState {
  final List<MemberDetailEntity> members;

  const MembersListLoaded({required this.members});

  @override
  List<Object?> get props => [members];
}

class MembersListEmpty extends MembersListState {
  const MembersListEmpty();
}

class MembersListFailure extends MembersListState {
  final String message;

  const MembersListFailure({required this.message});

  @override
  List<Object?> get props => [message];
}

// ============ Members List Cubit ============
class MembersListCubit extends Cubit<MembersListState> {
  MembersListCubit() : super(const MembersListInitial());

  final _getApprovedMembersUseCase = GetIt.I<GetApprovedMembersUseCase>();

  Future<void> fetchApprovedMembers({required String communityId}) async {
    emit(const MembersListLoading());
    final result = await _getApprovedMembersUseCase(communityId: communityId);

    result.fold(
      (failure) {
        debugPrint('❌ [MEMBERS LIST CUBIT] Fetch failed: ${failure.message}');
        emit(MembersListFailure(message: failure.message));
      },
      (members) {
        debugPrint('✅ [MEMBERS LIST CUBIT] Fetched ${members.length} members');
        if (members.isEmpty) {
          emit(const MembersListEmpty());
        } else {
          emit(MembersListLoaded(members: members));
        }
      },
    );
  }
}
