import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/service_locator.dart';
import '../cubit/tournament_cubit.dart';
import '../cubit/tournament_state.dart';
import '../widgets/tournament_list_item.dart';

class TournamentsPage extends StatelessWidget {
  const TournamentsPage({required this.communityId, super.key});

  final String communityId;

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (context) =>
            getIt<TournamentCubit>()..fetchTournaments(communityId),
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Tournaments'),
            centerTitle: true,
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      CreateTournamentPage(communityId: communityId),
                ),
              );
            },
            child: const Icon(Icons.add),
          ),
          body: BlocBuilder<TournamentCubit, TournamentState>(
            builder: (context, state) {
              if (state is TournamentLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is TournamentsLoaded) {
                return ListView.builder(
                  itemCount: state.tournaments.length,
                  itemBuilder: (context, index) {
                    final tournament = state.tournaments[index];
                    return TournamentListItem(tournament: tournament);
                  },
                );
              } else if (state is TournamentFailure) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 48,
                        color: Colors.red,
                      ),
                      const SizedBox(height: 16),
                      Text(state.message, textAlign: TextAlign.center),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () => context
                            .read<TournamentCubit>()
                            .fetchTournaments(communityId),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }
              return const Center(child: Text('No tournaments yet'));
            },
          ),
        ),
      );
}

class CreateTournamentPage extends StatefulWidget {
  const CreateTournamentPage({required this.communityId, super.key});

  final String communityId;

  @override
  State<CreateTournamentPage> createState() => _CreateTournamentPageState();
}

class _CreateTournamentPageState extends State<CreateTournamentPage> {
  final _nameController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _handleCreateTournament() async {
    if (_nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tournament name is required')),
      );
      return;
    }

    setState(() => _isLoading = true);

    await context.read<TournamentCubit>().createTournament(
          name: _nameController.text,
          communityId: widget.communityId,
        );

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) =>
      BlocListener<TournamentCubit, TournamentState>(
        listener: (context, state) {
          if (state is TournamentCreated) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Tournament "${state.tournament.name}" created!',
                ),
              ),
            );
            Navigator.pop(context);
          } else if (state is TournamentFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: ${state.message}')),
            );
            setState(() => _isLoading = false);
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Create Tournament'),
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Tournament Name',
                    hintText: 'e.g., Season 1: Masters',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _handleCreateTournament,
                    child: _isLoading
                        ? const CircularProgressIndicator()
                        : const Text('Create Tournament'),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
