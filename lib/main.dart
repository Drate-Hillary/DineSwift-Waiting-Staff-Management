import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:waiting_staff_mgt/app.dart';
import 'package:waiting_staff_mgt/services/supabase_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await SupabaseService.initialize();
  runApp(const DineSwiftWaitingStaffMgtApp());
}
