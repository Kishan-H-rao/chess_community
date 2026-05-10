// lib/features/auth/login/data/datasources/login_remote_data_source.dart
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../../core/errors/failures.dart';
import '../models/user_model.dart';

abstract class ILoginRemoteDataSource {
  Future<UserModel> login({required String email, required String password});
  Future<UserModel?> getCurrentSession();
  Future<void> logout();
}

class LoginRemoteDataSourceImpl implements ILoginRemoteDataSource {
  LoginRemoteDataSourceImpl({required this.supabaseClient});

  final SupabaseClient supabaseClient;

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      debugPrint('📱 [LOGIN API] POST /auth/v1/token?grant_type=password');
      debugPrint('📱 [LOGIN API] Email: $email');
      final response = await supabaseClient.auth.signInWithPassword(
        email: email,
        password: password,
      );

      final user = response.user;
      if (user == null) {
        throw AuthFailure('Login failed: User is null');
      }

      debugPrint('✅ [LOGIN API] Success - User ID: ${user.id}');
      final token = response.session?.accessToken?.substring(0, 50) ?? '';
      debugPrint('📱 [LOGIN API] Token: $token...');
      final profile = await _getOrCreateProfile(
        user.id,
        user.email!,
      );
      return UserModel(
        id: profile['id'],
        email: profile['email'],
        fullName: profile['full_name'],
        createdAt: DateTime.parse(profile['created_at']),
      );
    } on SocketException catch (e) {
      debugPrint('❌ [LOGIN API] Network Error: $e');
      throw AuthFailure(
        'No internet connection. Please check your network. Error: $e',
      );
    } on AuthFailure {
      debugPrint('❌ [LOGIN API] Auth Failure');
      rethrow;
    } catch (e) {
      debugPrint('❌ [LOGIN API] Error: ${e.toString()}');
      throw AuthFailure('Login error: ${e.toString()}');
    }
  }

  @override
  Future<UserModel?> getCurrentSession() async {
    try {
      debugPrint('📱 [SESSION API] Checking current session...');
      final session = supabaseClient.auth.currentSession;
      if (session == null) {
        debugPrint('❌ [SESSION API] No active session');
        return null;
      }

      debugPrint('✅ [SESSION API] Session found: ${session.user.email}');
      // If we have a session, try to get the profile
      // But don't crash if the profile table doesn't exist yet
      try {
        final profile = await _getOrCreateProfile(
          session.user.id,
          session.user.email!,
        );
        return UserModel(
          id: profile['id'],
          email: profile['email'],
          fullName: profile['full_name'],
          createdAt: DateTime.parse(profile['created_at']),
        );
      } catch (e) {
        // If we can't get the profile, just return a basic user object
        // This handles the case where the profiles table doesn't exist yet
        debugPrint('Warning: Could not fetch profile: $e');
        return UserModel(
          id: session.user.id,
          email: session.user.email ?? '',
          fullName: session.user.email ?? 'User',
          createdAt: DateTime.now(),
        );
      }
    } on Exception catch (e) {
      // Handle NotInitializedError and other exceptions gracefully
      debugPrint('❌ [SESSION API] Error: $e');
      return null; // No active session or initialization not complete
    } catch (e) {
      debugPrint('❌ [SESSION API] Unexpected error: $e');
      return null;
    }
  }

  @override
  Future<void> logout() async {
    try {
      debugPrint('📱 [LOGOUT API] POST /auth/v1/logout');
      await supabaseClient.auth.signOut();
      debugPrint('✅ [LOGOUT API] Success');
    } on SocketException catch (e) {
      debugPrint('❌ [LOGOUT API] Network Error: $e');
      throw AuthFailure(
        'Network error during logout. Error: $e',
      );
    } catch (e) {
      debugPrint('❌ [LOGOUT API] Error: ${e.toString()}');
      throw AuthFailure('Logout error: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> _getOrCreateProfile(
    String userId,
    String email,
  ) async {
    try {
      final response = await supabaseClient
          .from('profiles')
          .select('id, full_name, updated_at')
          .eq('id', userId)
          .maybeSingle();

      if (response != null) {
        // Add email from auth user since profile table doesn't store it
        return {
          ...response,
          'email': email,
          'created_at': response['updated_at'] ?? DateTime.now().toIso8601String(),
        };
      }

      final newProfile = await supabaseClient
          .from('profiles')
          .insert({
        'id': userId,
        'full_name': '',
      }).select('id, full_name, updated_at')
          .single();

      // Add email and created_at from auth user
      return {
        ...newProfile,
        'email': email,
        'created_at': newProfile['updated_at'] ?? DateTime.now().toIso8601String(),
      };
    } catch (e) {
      debugPrint('⚠️ Profile fetch warning: $e');
      return {
        'id': userId,
        'email': email,
        'full_name': '',
        'created_at': DateTime.now().toIso8601String(),
      };
    }
  }
}
