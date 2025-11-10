import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:waiting_staff_mgt/features/authentication/controllers/onboarding_controller.dart';
import 'package:waiting_staff_mgt/util/constants/colors.dart';
import 'package:waiting_staff_mgt/util/constants/size.dart';
import 'package:waiting_staff_mgt/util/device/device_utility.dart';


class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: AppSize.defaultSpace,
      bottom: DeviceUtility.getBottomNavigationBarHeight(),
      child: ElevatedButton(
        onPressed: ()=> OnBoardingController.instance.nextPage(),
        style: ElevatedButton.styleFrom(shape: const CircleBorder(), backgroundColor: AppColors.secondaryColor ),
        child: const Icon(Iconsax.arrow_right_3, color: AppColors.white)
      )
    );
  }
}