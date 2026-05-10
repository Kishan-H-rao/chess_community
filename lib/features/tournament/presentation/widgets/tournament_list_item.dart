import 'package:flutter/material.dart';
import '../../domain/entities/tournament_entity.dart';

class TournamentListItem extends StatelessWidget {
  const TournamentListItem({required this.tournament, super.key});

  final TournamentEntity tournament;

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: ListTile(
          leading: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.orange[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                tournament.name[0].toUpperCase(),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
            ),
          ),
          title: Text(
            tournament.name,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            'Created: ${tournament.createdAt.toString().split('.')[0]}',
          ),
          trailing: const Icon(Icons.arrow_forward_ios),
          onTap: () {
            // TODO: Navigate to tournament details
          },
        ),
      );
}
