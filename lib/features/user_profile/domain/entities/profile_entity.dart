// lib/features/user_profile/domain/entities/profile_entity.dart
import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  const ProfileEntity({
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
