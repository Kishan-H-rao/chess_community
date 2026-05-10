import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../domain/usecases/community_membership_usecases.dart';

// Membership Request State
abstract class MembershipRequestState extends Equatable {
  const MembershipRequestState();

  @override
  List<Object?> get props => [];
}

class MembershipRequestInitial extends MembershipRequestState {
  const MembershipRequestInitial();
}

class MembershipRequestLoading extends MembershipRequestState {
  const MembershipRequestLoading();
}

class MembershipRequestSent extends MembershipRequestState {
  const MembershipRequestSent();
}

class MembershipRequestFailure extends MembershipRequestState {
  final String message;

  const MembershipRequestFailure({required this.message});

  @override
  List<Object?> get props => [message];
}

// Membership Status State
abstract class MembershipStatusState extends Equatable {
  const MembershipStatusState();

  @override
  List<Object?> get props => [];
}

class MembershipStatusInitial extends MembershipStatusState {
  const MembershipStatusInitial();
}

class MembershipStatusLoading extends MembershipStatusState {
  const MembershipStatusLoading();
}

class MembershipStatusLoaded extends MembershipStatusState {
  final String? status; // 'pending', 'approved', 'rejected', null

  const MembershipStatusLoaded({required this.status});

  @override
  List<Object?> get props => [status];
}

class MembershipStatusFailure extends MembershipStatusState {
  final String message;

  const MembershipStatusFailure({required this.message});

  @override
  List<Object?> get props => [message];
}

// Membership Request Cubit
class MembershipRequestCubit extends Cubit<MembershipRequestState> {
  MembershipRequestCubit() : super(const MembershipRequestInitial());

  final _requestToJoinUseCase = GetIt.I<RequestToJoinCommunityUseCase>();

  Future<void> requestToJoin({required String communityId}) async {
    emit(const MembershipRequestLoading());
    final result = await _requestToJoinUseCase(communityId: communityId);

    result.fold(
      (failure) {
        debugPrint('❌ [MEMBERSHIP CUBIT] Request failed: ${failure.message}');
        emit(MembershipRequestFailure(message: failure.message));
      },
      (_) {
        debugPrint('✅ [MEMBERSHIP CUBIT] Request sent successfully');
        emit(const MembershipRequestSent());
      },
    );
  }

  void reset() {
    emit(const MembershipRequestInitial());
  }
}

// Membership Status Cubit
class MembershipStatusCubit extends Cubit<MembershipStatusState> {
  MembershipStatusCubit() : super(const MembershipStatusInitial());

  final _getUserStatusUseCase = GetIt.I<GetUserMembershipStatusUseCase>();
  final _listenToStatusUseCase = GetIt.I<ListenToUserMembershipStatusUseCase>();

  Future<void> fetchMembershipStatus({required String communityId}) async {
    emit(const MembershipStatusLoading());
    final result = await _getUserStatusUseCase(communityId: communityId);

    result.fold(
      (failure) {
        debugPrint('❌ [STATUS CUBIT] Fetch failed: ${failure.message}');
        emit(MembershipStatusFailure(message: failure.message));
      },
      (status) {
        debugPrint('✅ [STATUS CUBIT] Status: $status');
        emit(MembershipStatusLoaded(status: status));
      },
    );
  }

  void listenToStatusChanges({required String communityId}) {
    debugPrint('📡 [STATUS CUBIT] Listening to status changes');
    _listenToStatusUseCase(communityId: communityId).listen(
      (result) {
        result.fold(
          (failure) {
            debugPrint('❌ [STATUS CUBIT] Stream error: ${failure.message}');
            emit(MembershipStatusFailure(message: failure.message));
          },
          (status) {
            debugPrint('📡 [STATUS CUBIT] Status updated: $status');
            emit(MembershipStatusLoaded(status: status));
          },
        );
      },
      onError: (error) {
        debugPrint('❌ [STATUS CUBIT] Stream error: $error');
        emit(MembershipStatusFailure(message: error.toString()));
      },
    );
  }
}
