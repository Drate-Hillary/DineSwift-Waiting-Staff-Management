import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static const String supabaseUrl = 'https://eyxnvzkgrsjzvkbtgeuy.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImV5eG52emtncnNqenZrYnRnZXV5Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjEyMjMyMDYsImV4cCI6MjA3Njc5OTIwNn0.mO_3FVQLGeuFk1XuiQ2bg_H_5vUL1IKc09BWkExW_A0';

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}
