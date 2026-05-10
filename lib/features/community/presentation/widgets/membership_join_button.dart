import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../presentation/cubits/membership_request_cubit.dart';

class MembershipJoinButton extends StatefulWidget {
  final String communityId;
  final VoidCallback? onJoined;

  const MembershipJoinButton({
    Key? key,
    required this.communityId,
    this.onJoined,
  }) : super(key: key);

  @override
  State<MembershipJoinButton> createState() => _MembershipJoinButtonState();
}

class _MembershipJoinButtonState extends State<MembershipJoinButton> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider<MembershipRequestCubit>.value(
      value: GetIt.I<MembershipRequestCubit>(),
      child: BlocListener<MembershipRequestCubit, MembershipRequestState>(
        listener: (context, state) {
          if (state is MembershipRequestSent) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('✅ Join request sent!')),
            );
            widget.onJoined?.call();
          } else if (state is MembershipRequestFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('❌ ${state.message}')),
            );
          }
        },
        child: BlocBuilder<MembershipRequestCubit, MembershipRequestState>(
          builder: (context, state) {
            final isLoading = state is MembershipRequestLoading;

            return ElevatedButton.icon(
              onPressed: isLoading
                  ? null
                  : () {
                      context.read<MembershipRequestCubit>().requestToJoin(
                            communityId: widget.communityId,
                          );
                    },
              icon: Icon(isLoading ? Icons.hourglass_empty : Icons.login),
              label: Text(isLoading ? 'Requesting...' : 'Request to Join'),
            );
          },
        ),
      ),
    );
  }
}
