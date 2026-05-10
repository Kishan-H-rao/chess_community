import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../presentation/cubits/membership_request_cubit.dart';
import 'membership_join_button.dart';

class MembershipStatusWidget extends StatefulWidget {
  final String communityId;
  final VoidCallback? onJoined;

  const MembershipStatusWidget({
    Key? key,
    required this.communityId,
    this.onJoined,
  }) : super(key: key);

  @override
  State<MembershipStatusWidget> createState() => _MembershipStatusWidgetState();
}

class _MembershipStatusWidgetState extends State<MembershipStatusWidget> {
  late MembershipStatusCubit statusCubit;

  @override
  void initState() {
    super.initState();
    statusCubit = GetIt.I<MembershipStatusCubit>();
    // Fetch initial status and listen to changes
    statusCubit.fetchMembershipStatus(communityId: widget.communityId);
    statusCubit.listenToStatusChanges(communityId: widget.communityId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MembershipStatusCubit>.value(
      value: statusCubit,
      child: BlocBuilder<MembershipStatusCubit, MembershipStatusState>(
        builder: (context, state) {
          if (state is MembershipStatusLoading) {
            return const Chip(label: Text('Loading...'));
          }

          if (state is MembershipStatusFailure) {
            return Chip(
              label: Text('Error: ${state.message}'),
              backgroundColor: Colors.red.withOpacity(0.3),
            );
          }

          if (state is MembershipStatusLoaded) {
            final status = state.status;

            if (status == null) {
              // User is not a member - show join button
              return MembershipJoinButton(
                communityId: widget.communityId,
                onJoined: widget.onJoined,
              );
            } else if (status == 'pending') {
              return Chip(
                label: const Text('⏳ Pending Approval'),
                backgroundColor: Colors.orange.withOpacity(0.3),
              );
            } else if (status == 'approved') {
              return Chip(
                label: const Text('✅ Member'),
                backgroundColor: Colors.green.withOpacity(0.3),
              );
            } else if (status == 'rejected') {
              return Chip(
                label: const Text('❌ Request Rejected'),
                backgroundColor: Colors.red.withOpacity(0.3),
              );
            }

            return const Chip(label: Text('Unknown Status'));
          }

          return const Chip(label: Text('Not a member'));
        },
      ),
    );
  }

  @override
  void dispose() {
    // Don't close the cubit as it's a singleton
    super.dispose();
  }
}
