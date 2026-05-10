import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/service_locator.dart';
import '../cubit/game_cubit.dart';
import '../cubit/game_state.dart';
import '../widgets/game_list_item.dart';

class GamesPage extends StatelessWidget {
  const GamesPage({required this.tournamentId, super.key});

  final String tournamentId;

  @override
  Widget build(BuildContext context) => BlocProvider(
      create: (context) => getIt<GameCubit>()
            ..fetchGamesByTournament(tournamentId),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Matches & Scores'),
          centerTitle: true,
        ),
        body: BlocBuilder<GameCubit, GameState>(
          builder: (context, state) {
            if (state is GameLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is GamesLoaded) {
              return ListView.builder(
                itemCount: state.games.length,
                itemBuilder: (context, index) {
                  final game = state.games[index];
                  return GameListItem(
                    game: game,
                    onScoreSubmit: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SubmitScorePage(game: game),
                        ),
                      );
                    },
                  );
                },
              );
            } else if (state is GameFailure) {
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
                        context
                            .read<GameCubit>()
                            .fetchGamesByTournament(tournamentId);
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }
            return const Center(
              child: Text('No matches yet'),
            );
          },
        ),
      ),
    );
}

class SubmitScorePage extends StatefulWidget {
  const SubmitScorePage({required this.game, super.key});

  final dynamic game;

  @override
  State<SubmitScorePage> createState() => _SubmitScorePageState();
}

class _SubmitScorePageState extends State<SubmitScorePage> {
  late int _scoreA;
  late int _scoreB;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _scoreA = widget.game.scoreA ?? 0;
    _scoreB = widget.game.scoreB ?? 0;
  }

  Future<void> _handleSubmitScore() async {
    setState(() => _isLoading = true);

    await context.read<GameCubit>().submitGameResult(
      gameId: widget.game.id,
      scoreA: _scoreA,
      scoreB: _scoreB,
    );

    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => BlocListener<GameCubit, GameState>(
      listener: (context, state) {
        if (state is GameResultSubmitted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Score submitted successfully!')),
          );
          Navigator.pop(context);
        } else if (state is GameFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: ${state.message}')),
          );
          setState(() => _isLoading = false);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Submit Score'),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Enter the final score',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      const Text('Player A'),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: 80,
                        child: TextField(
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(fontSize: 32),
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (value) {
                            setState(() => _scoreA = int.tryParse(value) ?? 0);
                          },
                          controller: TextEditingController(
                            text: _scoreA.toString(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Text(
                    'vs',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Column(
                    children: [
                      const Text('Player B'),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: 80,
                        child: TextField(
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(fontSize: 32),
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (value) {
                            setState(() => _scoreB = int.tryParse(value) ?? 0);
                          },
                          controller: TextEditingController(
                            text: _scoreB.toString(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleSubmitScore,
                  child: _isLoading
                      ? const CircularProgressIndicator()
                      : const Text('Submit Score'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
}
