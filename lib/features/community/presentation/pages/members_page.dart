import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../presentation/cubits/members_management_cubit.dart';

class MembersPage extends StatefulWidget {
  final String communityId;
  final bool isAdmin; // Whether the viewer is a creator/organizer

  const MembersPage({
    Key? key,
    required this.communityId,
    this.isAdmin = false,
  }) : super(key: key);

  @override
  State<MembersPage> createState() => _MembersPageState();
}

class _MembersPageState extends State<MembersPage> {
  late MembersListCubit membersListCubit;
  late MemberActionsCubit memberActionsCubit;

  @override
  void initState() {
    super.initState();
    membersListCubit = GetIt.I<MembersListCubit>();
    memberActionsCubit = GetIt.I<MemberActionsCubit>();

    // Fetch approved members
    membersListCubit.fetchApprovedMembers(communityId: widget.communityId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Community Members'),
        elevation: 0,
      ),
      body: MultiBlocProvider(
        providers: [
          BlocProvider<MembersListCubit>.value(value: membersListCubit),
          BlocProvider<MemberActionsCubit>.value(value: memberActionsCubit),
        ],
        child: BlocListener<MemberActionsCubit, MemberActionState>(
          listener: (context, state) {
            if (state is MemberActionSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
              // Refresh the members list
              membersListCubit.fetchApprovedMembers(communityId: widget.communityId);
              memberActionsCubit.reset();
            } else if (state is MemberActionFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('❌ ${state.message}')),
              );
              memberActionsCubit.reset();
            }
          },
          child: BlocBuilder<MembersListCubit, MembersListState>(
            builder: (context, state) {
              if (state is MembersListLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is MembersListFailure) {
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
                          membersListCubit.fetchApprovedMembers(
                            communityId: widget.communityId,
                          );
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }

              if (state is MembersListEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.people_outline, size: 48, color: Colors.grey),
                      const SizedBox(height: 16),
                      const Text('No approved members yet'),
                    ],
                  ),
                );
              }

              if (state is MembersListLoaded) {
                return RefreshIndicator(
                  onRefresh: () {
                    return Future.microtask(() {
                      membersListCubit.fetchApprovedMembers(
                        communityId: widget.communityId,
                      );
                    });
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: state.members.length,
                    itemBuilder: (context, index) {
                      final member = state.members[index];

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Text(member.fullName.isNotEmpty
                                ? member.fullName[0].toUpperCase()
                                : '?'),
                          ),
                          title: Text(member.fullName),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (member.chessComUsername != null)
                                Text(
                                  '♞ Chess.com: ${member.chessComUsername}',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              if (member.lichessUsername != null)
                                Text(
                                  '♞ Lichess: ${member.lichessUsername}',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              Text(
                                'Joined: ${member.requestedAt.toString().split('.')[0]}',
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                          trailing: widget.isAdmin
                              ? PopupMenuButton<String>(
                                  onSelected: (value) {
                                    if (value == 'remove') {
                                      showDialog(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          title: const Text('Remove Member?'),
                                          content: Text(
                                            'Are you sure you want to remove ${member.fullName} from this community?',
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.pop(context),
                                              child: const Text('Cancel'),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                                memberActionsCubit.removeMember(
                                                  membershipId: member.membershipId,
                                                );
                                              },
                                              child: const Text('Remove'),
                                            ),
                                          ],
                                        ),
                                      );
                                    }
                                  },
                                  itemBuilder: (BuildContext context) => [
                                    const PopupMenuItem<String>(
                                      value: 'remove',
                                      child: Row(
                                        children: [
                                          Icon(Icons.remove_circle, color: Colors.red),
                                          SizedBox(width: 8),
                                          Text('Remove Member'),
                                        ],
                                      ),
                                    ),
                                  ],
                                )
                              : null,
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
