import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:waiting_staff_mgt/features/authentication/screens/login/widgets/forgot_password.dart';
import 'package:waiting_staff_mgt/features/navigation/screens/bottom_navigation.dart';
import 'package:waiting_staff_mgt/util/constants/colors.dart';
import 'package:waiting_staff_mgt/util/constants/size.dart';
import 'package:waiting_staff_mgt/util/constants/text_strings.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      body: Center(
        child: Container(
          height: 400,
          width: 450,
          decoration: BoxDecoration(
            color: AppColors.white, 
            borderRadius: BorderRadius.circular(
              AppSize.cardRadiusSm,

            ),
            border: Border.all(
              color: AppColors.backgroundLight
            )
          ),
          padding: const EdgeInsets.symmetric(horizontal: AppSize.lg),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                TextStrings.loginTitle,
                style: TextStyle(
                  fontSize: AppSize.fontSizeLg,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkblue,
                ),
              ),
              const Text(
                TextStrings.loginSubTitle,
                style: TextStyle(
                  fontSize: AppSize.fontSizeXs,
                  color: Colors.blueGrey,
                ),
              ),
              const SizedBox(height: AppSize.sizedBoxHeightLg),

              // Username field
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  TextStrings.employeeId,
                  style: TextStyle(
                    fontSize: AppSize.fontSizeMd,
                    fontWeight: FontWeight.w500,
                    color: AppColors.darkblue,
                  ),
                ),
              ),
              TextField(
                decoration: InputDecoration(
                  hintText: TextStrings.employeeIdHint,
                  prefixIcon: const Icon(Iconsax.user),
                  filled: true,
                  fillColor: AppColors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      AppSize.cardRadiusSm
                    ),
                    borderSide: const BorderSide(color:AppColors.lighterBlue),
                  ),
                  focusedBorder: OutlineInputBorder( // Added for better UX
                    borderRadius: BorderRadius.circular(
                      AppSize.cardRadiusSm
                    ),
                    borderSide: const BorderSide(color: AppColors.primaryColor),
                  ),
                ),
              ),
              const SizedBox(height: AppSize.sizedBoxHeightMd),

              // Password field
              Row(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      TextStrings.password,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.darkblue,
                      ),
                    ),
                  ),

                  const Spacer(),

                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        Get.to(()=> const ForgotPasswordScreen());
                      },
                      child: const Text(
                        TextStrings.forgotPassword,
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: TextStrings.passwordHint,
                  prefixIcon: const Icon(Iconsax.lock),
                  suffixIcon: const Icon(Iconsax.eye_slash),
                  filled: true,
                  fillColor: const Color(0xFFF6F7F8),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFFCFD9E7)),
                  ),
                  focusedBorder: OutlineInputBorder( // Added for better UX
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFF136DEC)),
                  ),
                ),
              ),
        
              const SizedBox(height: 32),

              // Login button
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 56),
                  backgroundColor: Colors.deepOrange.shade700,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                icon: const Icon(Iconsax.login, color: Colors.white, size: 24),
                label: const Text(
                  TextStrings.loginButton,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                onPressed: () {
                  Get.to(()=> BottomNavigation());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
