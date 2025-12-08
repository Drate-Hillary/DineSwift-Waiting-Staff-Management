import 'package:crypto/crypto.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:waiting_staff_mgt/features/authentication/screens/login/login_screen.dart';
import 'dart:convert';
import 'package:waiting_staff_mgt/services/supabase_service.dart';

class AuthService {
  static final supabase = SupabaseService.client;

  static Future<Map<String, dynamic>?> loginWaitingStaff(String email, String password) async {
    try {
      final user = await supabase
          .from('users')
          .select('id, email, password, username, profile_image')
          .eq('email', email)
          .maybeSingle();

      if (user == null) {
        throw Exception('invalid credentials');
      }

      final hashedPassword = sha256.convert(utf8.encode(password)).toString();
      if (user['password'] != hashedPassword) {
        throw Exception('Invalid credentials');
      }

      final restaurantStaff = await supabase
          .from('restaurant_staff')
          .select('employee_id')
          .eq('user_id', user['id'])
          .maybeSingle();

      if (restaurantStaff == null) {
        throw Exception('Not Waiting Staff');
      }

      final authGroup = await supabase
          .from('auth_group')
          .select()
          .eq('name', 'Waiting Staff')
          .maybeSingle();

      if (authGroup == null) {
        throw Exception('Not Waiting Staff');
      }

      return {
        'id': user['id'],
        'email': user['email'],
        'username': user['username'],
        'image': user['profile_image'],
        'role': authGroup['name'],
        'employee_id': restaurantStaff['employee_id'],
      };
    } catch (e) {
      rethrow;
    }
  }

  static Future<void> logout() async {
    final storage = GetStorage();
    await storage.erase();
    Get.offAll(() => const LoginScreen());
  }
}
