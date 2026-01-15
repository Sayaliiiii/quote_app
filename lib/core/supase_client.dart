import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static Future<void> init() async {
    await Supabase.initialize(
      url: 'https://uzuuxiaexurkcyyckdpe.supabase.co',

      anonKey: 'sb_publishable_N2PSRsMksb-uKw6aviOpig_IimVLqxr',
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}
