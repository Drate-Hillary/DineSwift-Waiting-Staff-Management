import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:iconsax/iconsax.dart';
import 'package:waiting_staff_mgt/features/authentication/screens/login/widgets/forgot_password.dart';
import 'package:waiting_staff_mgt/features/navigation/screens/bottom_navigation.dart';
import 'package:waiting_staff_mgt/services/auth_service.dart';
import 'package:waiting_staff_mgt/util/constants/colors.dart';
import 'package:waiting_staff_mgt/util/constants/size.dart';
import 'package:waiting_staff_mgt/util/constants/text_strings.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {    
    return LoginScreenContent();
  }
}

class LoginScreenContent extends StatefulWidget {
  const LoginScreenContent({super.key});

  @override
  State<LoginScreenContent> createState() => LoginScreenContentState();
}

class LoginScreenContentState extends State<LoginScreenContent> {
  bool isPasswordVisible = false;
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLoading = false;

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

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
                  fontSize: AppSize.fontSizeXl,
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
                controller: usernameController,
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
                  focusedBorder: OutlineInputBorder(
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
                controller: passwordController,
                obscureText: !isPasswordVisible,
                decoration: InputDecoration(
                  hintText: TextStrings.passwordHint,
                  prefixIcon: const Icon(Iconsax.lock),
                  suffixIcon: IconButton(
                    icon: Icon(isPasswordVisible ? Iconsax.eye : Iconsax.eye_slash),
                    onPressed: () {
                      setState(() { isPasswordVisible = !isPasswordVisible; });
                    },
                    color: AppColors.darkblue,
                  ),
                  filled: true,
                  fillColor: AppColors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFFCFD9E7)),
                  ),
                  focusedBorder: OutlineInputBorder(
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
                  backgroundColor: AppColors.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                icon: isLoading ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: AppColors.black, strokeWidth: 2)) : const Icon(Iconsax.login, color: AppColors.white, size: 24),
                label: Text(
                  isLoading ? TextStrings.logging : TextStrings.loginButton,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isLoading ? AppColors.black : AppColors.white,
                  ),
                ),
                onPressed: isLoading ? null : () async {
                  setState(() => isLoading = true);
                  try {
                    final user = await AuthService.loginWaitingStaff(usernameController.text, passwordController.text);
                    
                    if (user != null) {
                      final storage = GetStorage();
                      await storage.write('user_name', user['username']);
                      await storage.write('user_image', user['image']);
                      await storage.write('email', user['email'] ?? '');
                      await storage.write('employee_id', user['employee_id']);

                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text(TextStrings.loginSuccessful),
                            backgroundColor: AppColors.emeraldGreen,
                            behavior: SnackBarBehavior.floating,
                            margin: const EdgeInsets.all(20),
                          ),
                        );
                      }
                      Get.offAll(() => const BottomNavigation());
                    } else {
                      if (context.mounted){
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(TextStrings.invalid),
                            backgroundColor: Colors.red,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    }
                  } catch (e) {
                    if (context.mounted){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
                      );
                    };
                    
                  }
                  if (mounted) {
                    setState(() => isLoading = false);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
