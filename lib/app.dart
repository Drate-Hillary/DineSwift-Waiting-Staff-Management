import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:waiting_staff_mgt/features/authentication/screens/onboarding/onboarding_screen.dart';
import 'package:waiting_staff_mgt/util/theme/theme.dart';

class DineSwiftWaitingStaffMgtApp extends StatelessWidget {
  const DineSwiftWaitingStaffMgtApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp( 
      themeMode: ThemeMode.system,
      theme: AppTheme.lightTheme,
      home: OnBoardingScreen(),
      debugShowCheckedModeBanner: false,
      
    );
  }
}