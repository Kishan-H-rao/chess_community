// lib/features/community/domain/entities/community_entity.dart
import 'package:equatable/equatable.dart';

class CommunityEntity extends Equatable {
  const CommunityEntity({
    required this.id,
    required this.name,
    required this.slug,
    required this.ownerId,
    required this.createdAt,
  });

  final String id;
  final String name;
  final String slug;
  final String ownerId;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, name, slug, ownerId, createdAt];
}
