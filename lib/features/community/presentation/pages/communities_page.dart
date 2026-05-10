import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../../../core/service_locator.dart';
import '../cubit/community_cubit.dart';
import '../cubit/community_state.dart';
import '../widgets/community_list_item.dart';

class CommunitiesPage extends StatelessWidget {
  const CommunitiesPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
      create: (context) => getIt<CommunityCubit>()..fetchCommunities(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Communities'),
          centerTitle: true,
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider<CommunityCubit>(
                  create: (_) => GetIt.instance<CommunityCubit>(),
                  child: const CreateCommunityPage(),
                ),
              ),
            );
          },
          child: const Icon(Icons.add),
        ),
        body: BlocBuilder<CommunityCubit, CommunityState>(
          builder: (context, state) {
            if (state is CommunityLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CommunitiesLoaded) {
              return ListView.builder(
                itemCount: state.communities.length,
                itemBuilder: (context, index) {
                  final community = state.communities[index];
                  return CommunityListItem(community: community);
                },
              );
            } else if (state is CommunityFailure) {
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
                      onPressed: () {
                        context.read<CommunityCubit>().fetchCommunities();
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }
            return const Center(
              child: Text('No communities yet'),
            );
          },
        ),
      ),
    );
}

class CreateCommunityPage extends StatefulWidget {
  const CreateCommunityPage({super.key});

  @override
  State<CreateCommunityPage> createState() => _CreateCommunityPageState();
}

class _CreateCommunityPageState extends State<CreateCommunityPage> {
  final _nameController = TextEditingController();
  final _slugController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _slugController.dispose();
    super.dispose();
  }

  Future<void> _handleCreateCommunity() async {
    if (_nameController.text.isEmpty || _slugController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All fields are required')),
      );
      return;
    }

    setState(() => _isLoading = true);

    await context.read<CommunityCubit>().createCommunity(
      name: _nameController.text,
      slug: _slugController.text,
    );

    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) =>
      BlocListener<CommunityCubit, CommunityState>(
      listener: (context, state) {
        if (state is CommunityCreated) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Community "${state.community.name}" created!',
              ),
            ),
          );
          Navigator.pop(context);
        } else if (state is CommunityFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: ${state.message}')),
          );
          setState(() => _isLoading = false);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Create Community'),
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
                  labelText: 'Community Name',
                  hintText: 'e.g., Global Chess League',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _slugController,
                decoration: const InputDecoration(
                  labelText: 'Slug',
                  hintText: 'e.g., gcl-2026',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleCreateCommunity,
                  child: _isLoading
                      ? const CircularProgressIndicator()
                      : const Text('Create Community'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
}
