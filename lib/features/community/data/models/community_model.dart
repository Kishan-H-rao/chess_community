import '../../domain/entities/community_entity.dart';

class CommunityModel extends CommunityEntity {
  const CommunityModel({
    required super.id,
    required super.name,
    required super.slug,
    required super.ownerId,
    required super.createdAt,
  });

  factory CommunityModel.fromJson(Map<String, dynamic> json) =>
      CommunityModel(
        id: json['id'] as String,
        name: json['name'] as String,
        slug: json['slug'] as String,
        ownerId: json['owner_id'] as String,
        createdAt: DateTime.parse(json['created_at'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'slug': slug,
        'owner_id': ownerId,
        'created_at': createdAt.toIso8601String(),
      };
}
