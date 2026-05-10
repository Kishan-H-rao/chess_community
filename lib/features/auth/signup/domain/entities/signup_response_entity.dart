// lib/features/auth/signup/domain/entities/signup_response_entity.dart
import 'package:equatable/equatable.dart';

class SignUpResponseEntity extends Equatable {
  const SignUpResponseEntity({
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
