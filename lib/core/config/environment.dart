// ignore_for_file: avoid_classes_with_only_static_members
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Environment configuration for the Chess Community app
/// Loads from .env file with fallback to hardcoded development values
class Environment {
  static const String _devSupabaseUrl =
      'https://hnxvyyjugoodsnvzhjxy.supabase.co';
  static const String _devSupabaseKey =
      'sb_publishable_TpP5wxTF4PYZwqvrqvT5Gw_kkPhvanO';

  static late String supabaseUrl;
  static late String supabaseAnonKey;

  /// Initialize environment variables from .env or use development defaults
  static Future<void> init() async {
    try {
      // Load from .env file
      await dotenv.load();
      supabaseUrl = dotenv.env['SUPABASE_URL'] ?? _devSupabaseUrl;
      supabaseAnonKey = dotenv.env['SUPABASE_ANON_KEY'] ?? _devSupabaseKey;
    } catch (e) {
      // Fallback to development values if .env not found
      supabaseUrl = _devSupabaseUrl;
      supabaseAnonKey = _devSupabaseKey;
      debugPrint('Environment: Using development defaults (.env not found)');
    }
  }

  /// Check if all required environment variables are set
  static bool validate() =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;

  /// Get a debug-friendly representation (redacted sensitive data)
  static String debugInfo() =>
      '''
Environment Configuration:
- Supabase URL: ${supabaseUrl.replaceAll(RegExp(r'.supabase.co'), '***')}
- Supabase Key: ${supabaseAnonKey.replaceRange(20, supabaseAnonKey.length, '***')}
''';
}
