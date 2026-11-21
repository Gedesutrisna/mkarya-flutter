import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  SupabaseConfig._();

  static String get supabaseUrl =>
      dotenv.env['SUPABASE_URL'] ?? 'https://yozmcncoooaimlgkqxnd.supabase.co';

  static String get supabasePublishableKey =>
      dotenv.env['SUPABASE_PUBLISHABLE_KEY'] ??
      'sb_publishable_lmvwaqQwtnY7IlO7PbXnBA_Ii-mrnl7';

  static Future<void> initialize() async {
    try {
      await Supabase.initialize(
        url: supabaseUrl,
        publishableKey: supabasePublishableKey,
      );
    } catch (_) {}
  }

  static SupabaseClient get client => Supabase.instance.client;
}
