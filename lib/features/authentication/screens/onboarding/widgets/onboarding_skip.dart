import 'package:flutter/material.dart';
import 'package:waiting_staff_mgt/features/authentication/controllers/onboarding_controller.dart';
import 'package:waiting_staff_mgt/util/constants/size.dart';
import 'package:waiting_staff_mgt/util/device/device_utility.dart';

class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: DeviceUtility.getStatusBarHeight(context),
      right: AppSize.defaultSpace,
      child: TextButton(
        onPressed: ()=> OnBoardingController.instance.skipPage(), 
        child: const Text(
          "Skip",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}