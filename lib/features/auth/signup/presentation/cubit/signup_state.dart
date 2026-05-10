// lib/features/auth/signup/presentation/cubit/signup_state.dart
import 'package:equatable/equatable.dart';
import '../../domain/entities/signup_response_entity.dart';

abstract class SignUpState extends Equatable {
  const SignUpState();

  @override
  List<Object?> get props => [];
}

class SignUpInitial extends SignUpState {
  const SignUpInitial();
}

class SignUpLoading extends SignUpState {
  const SignUpLoading();
}

class SignUpSuccess extends SignUpState {
  const SignUpSuccess({required this.user});

  final SignUpResponseEntity user;

  @override
  List<Object?> get props => [user];
}

class SignUpFailure extends SignUpState {
  const SignUpFailure({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}
