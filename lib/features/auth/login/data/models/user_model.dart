// lib/features/auth/login/data/models/user_model.dart
import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.email,
    required super.createdAt,
    super.fullName,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] as String,
        email: json['email'] as String,
        createdAt: DateTime.parse(json['created_at'] as String),
        fullName: json['full_name'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'full_name': fullName,
        'created_at': createdAt.toIso8601String(),
      };

  UserEntity toEntity() => UserEntity(
        id: id,
        email: email,
        fullName: fullName,
        createdAt: createdAt,
      );
}
