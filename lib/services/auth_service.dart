import 'supabase_service.dart';

class AuthService {
  static Future<Map<String, dynamic>?> loginWaiter(String username, String password) async {
    try {
      final response = await SupabaseService.client
        .from('users')
        .select()
        .eq('username', username)
        .eq('password', password)
        .maybeSingle();
      
      return response;
    } catch (e) {
      print('Login error: $e');
      return null;
    }
  }
}
