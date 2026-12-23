import 'package:supabase_flutter/supabase_flutter.dart';

/// Optional Supabase connection for the two Roger's Barber applications.
///
/// When credentials are absent, the app remains in local demonstration mode.
class SupabaseConfig {
  SupabaseConfig._();

  static const url = String.fromEnvironment('SUPABASE_URL');
  static const publishableKey =
      String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');

  static bool get isConfigured =>
      url.isNotEmpty && publishableKey.isNotEmpty;

  static bool _initialized = false;

  static bool get isInitialized => _initialized;

  static SupabaseClient? get client =>
      _initialized ? Supabase.instance.client : null;

  static Future<bool> initialize() async {
    if (!isConfigured) return false;
    if (_initialized) return true;

    await Supabase.initialize(
      url: url,
      publishableKey: publishableKey,
    );
    _initialized = true;
    return true;
  }
}
