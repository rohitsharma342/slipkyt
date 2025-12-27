import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static const String supabaseUrl = 'https://guivlmeaduybsmapgrvu.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imd1aXZsbWVhZHV5YnNtYXBncnZ1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjY4MTkwNjYsImV4cCI6MjA4MjM5NTA2Nn0.oc60Sltu7S4E5oM_UZxF4u2ZtLKGtqA02Rxmx75ROoE';
  
  static SupabaseClient get client => Supabase.instance.client;
}