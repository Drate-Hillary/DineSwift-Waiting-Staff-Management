import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:waiting_staff_mgt/features/authentication/screens/login/widgets/verification_code.dart';
import 'package:waiting_staff_mgt/util/constants/colors.dart';
import 'package:waiting_staff_mgt/util/constants/size.dart';
import 'package:waiting_staff_mgt/util/constants/text_strings.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                TextStrings.forgotPasswordTitle,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 28.5,
                  color: Color(0xFF2D2D2D),
                ),
                textAlign: TextAlign.center,
              ),
              const Text(
                TextStrings.forgotPasswordSubTitle,
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF6B7280),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  TextStrings.employeeIdOrEmail,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[800],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: const Icon(Iconsax.user, size: 25),
                  ),
                  hintText: TextStrings.employeeIdOrEmailHint,
                  hintStyle: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF2D2D2D),
                  ),
                  filled: true,

                  fillColor: const Color(0xFFF9FAFB),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSize.borderRadiusSm),
                    borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 20,
                  ),
                  focusedBorder: OutlineInputBorder( // Added for better UX
                    borderRadius: BorderRadius.circular(
                      AppSize.cardRadiusSm
                    ),
                    borderSide: const BorderSide(color: AppColors.primaryColor),
                  ),
                ),
              ),
              const SizedBox(height: AppSize.sizedBoxHeightLg),
              SizedBox(
                width: 320,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Get.to(()=> const VerificationCodeScreen());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B82F6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    TextStrings.continueButton,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 8),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(Iconsax.arrow_left, color: Colors.grey[800], size: 20),
                    const SizedBox(width: 8),
                    const Text(
                      TextStrings.backToLogin,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
