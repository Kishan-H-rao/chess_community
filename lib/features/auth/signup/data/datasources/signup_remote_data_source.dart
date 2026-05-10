// lib/features/auth/signup/data/datasources/signup_remote_data_source.dart
// ignore_for_file: one_member_abstracts
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../../core/errors/failures.dart';
import '../models/signup_response_model.dart';

abstract class ISignUpRemoteDataSource {
  Future<SignUpResponseModel> signUp({
    required String email,
    required String password,
    required String fullName,
  });
}

class SignUpRemoteDataSourceImpl implements ISignUpRemoteDataSource {
  SignUpRemoteDataSourceImpl({required this.supabaseClient});

  final SupabaseClient supabaseClient;

  @override
  Future<SignUpResponseModel> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      debugPrint('📱 [SIGNUP API] POST /auth/v1/signup');
      debugPrint('📱 [SIGNUP API] Email: $email, Full Name: $fullName');
      final response = await supabaseClient.auth.signUp(
        email: email,
        password: password,
      );

      final user = response.user;
      if (user == null) {
        throw AuthFailure('Sign up failed: User is null');
      }

      debugPrint('✅ [SIGNUP API] User created - ID: ${user.id}');
      debugPrint('📱 [SIGNUP API] Creating profile...');
      // Create profile (email is stored in auth.users, not profiles table)
      final profile = await supabaseClient
          .from('profiles')
          .insert({
        'id': user.id,
        'full_name': fullName,
      }).select('id, full_name, updated_at')
          .single();

      debugPrint('✅ [SIGNUP API] Profile created: ${profile['id']}');
      return SignUpResponseModel(
        id: profile['id'],
        email: email,
        fullName: profile['full_name'] ?? fullName,
        createdAt: DateTime.parse(profile['updated_at'] ?? DateTime.now().toIso8601String()),
      );
    } on SocketException catch (e) {
      debugPrint('❌ [SIGNUP API] Network Error: $e');
      throw AuthFailure(
        'No internet connection. Please check your network. Error: $e',
      );
    } on AuthFailure {
      debugPrint('❌ [SIGNUP API] Auth Failure');
      rethrow;
    } catch (e) {
      debugPrint('❌ [SIGNUP API] Error: ${e.toString()}');
      throw AuthFailure('Sign up error: ${e.toString()}');
    }
  }
}
