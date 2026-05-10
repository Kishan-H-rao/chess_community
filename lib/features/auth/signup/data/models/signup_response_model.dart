// lib/features/auth/signup/data/models/signup_response_model.dart
import '../../domain/entities/signup_response_entity.dart';

class SignUpResponseModel extends SignUpResponseEntity {
  const SignUpResponseModel({
    required super.id,
    required super.email,
    required super.createdAt,
    super.fullName,
  });

  factory SignUpResponseModel.fromJson(Map<String, dynamic> json) =>
      SignUpResponseModel(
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

  SignUpResponseEntity toEntity() => SignUpResponseEntity(
        id: id,
        email: email,
        fullName: fullName,
        createdAt: createdAt,
      );
}
