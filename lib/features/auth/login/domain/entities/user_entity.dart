// lib/features/auth/login/domain/entities/user_entity.dart
import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  const UserEntity({
    required this.id,
    required this.email,
    required this.createdAt,
    this.fullName,
  });

  final String id;
  final String email;
  final String? fullName;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, email, fullName, createdAt];
}
