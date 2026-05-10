import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../presentation/cubits/members_management_cubit.dart';

class PendingRequestsPage extends StatefulWidget {
  final String communityId;

  const PendingRequestsPage({
    Key? key,
    required this.communityId,
  }) : super(key: key);

  @override
  State<PendingRequestsPage> createState() => _PendingRequestsPageState();
}

class _PendingRequestsPageState extends State<PendingRequestsPage> {
  late PendingRequestsCubit pendingRequestsCubit;
  late MemberActionsCubit memberActionsCubit;

  @override
  void initState() {
    super.initState();
    pendingRequestsCubit = GetIt.I<PendingRequestsCubit>();
    memberActionsCubit = GetIt.I<MemberActionsCubit>();

    // Fetch pending requests and set up real-time listener
    pendingRequestsCubit.fetchPendingRequests(communityId: widget.communityId);
    pendingRequestsCubit.listenToPendingRequests(communityId: widget.communityId);
  }

  @override
  Widget build(BuildContext context) {
    final currentUserId = Supabase.instance.client.auth.currentUser?.id ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Join Requests'),
        elevation: 0,
      ),
      body: MultiBlocProvider(
        providers: [
          BlocProvider<PendingRequestsCubit>.value(value: pendingRequestsCubit),
          BlocProvider<MemberActionsCubit>.value(value: memberActionsCubit),
        ],
        child: BlocListener<MemberActionsCubit, MemberActionState>(
          listener: (context, state) {
            if (state is MemberActionSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
              // Refresh the pending requests list
              pendingRequestsCubit.fetchPendingRequests(communityId: widget.communityId);
              memberActionsCubit.reset();
            } else if (state is MemberActionFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('❌ ${state.message}')),
              );
              memberActionsCubit.reset();
            }
          },
          child: BlocBuilder<PendingRequestsCubit, PendingRequestsState>(
            builder: (context, state) {
              if (state is PendingRequestsLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is PendingRequestsFailure) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error, size: 48, color: Colors.red),
                      const SizedBox(height: 16),
                      Text('Error: ${state.message}'),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          pendingRequestsCubit.fetchPendingRequests(
                            communityId: widget.communityId,
                          );
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }

              if (state is PendingRequestsEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.inbox, size: 48, color: Colors.grey),
                      const SizedBox(height: 16),
                      const Text('No pending requests'),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: () {
                          pendingRequestsCubit.fetchPendingRequests(
                            communityId: widget.communityId,
                          );
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text('Refresh'),
                      ),
                    ],
                  ),
                );
              }

              if (state is PendingRequestsLoaded) {
                return RefreshIndicator(
                  onRefresh: () {
                    return Future.microtask(() {
                      pendingRequestsCubit.fetchPendingRequests(
                        communityId: widget.communityId,
                      );
                    });
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: state.requests.length,
                    itemBuilder: (context, index) {
                      final request = state.requests[index];

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Text(request.fullName.isNotEmpty
                                ? request.fullName[0].toUpperCase()
                                : '?'),
                          ),
                          title: Text(request.fullName),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (request.chessComUsername != null)
                                Text(
                                  'Chess.com: ${request.chessComUsername}',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              if (request.lichessUsername != null)
                                Text(
                                  'Lichess: ${request.lichessUsername}',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              Text(
                                'Requested: ${request.requestedAt.toString().split('.')[0]}',
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                          trailing: SizedBox(
                            width: 120,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.check, color: Colors.green),
                                  onPressed: () {
                                    memberActionsCubit.approveMember(
                                      membershipId: request.membershipId,
                                      approverUserId: currentUserId,
                                    );
                                  },
                                  tooltip: 'Approve',
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close, color: Colors.red),
                                  onPressed: () {
                                    memberActionsCubit.rejectMember(
                                      membershipId: request.membershipId,
                                      approverUserId: currentUserId,
                                    );
                                  },
                                  tooltip: 'Reject',
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              }

              return const Center(child: Text('Unknown state'));
            },
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Don't close cubits as they're singletons
    super.dispose();
  }
}
