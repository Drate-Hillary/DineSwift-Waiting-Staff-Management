import 'package:flutter/material.dart';
import 'package:waiting_staff_mgt/features/authentication/controllers/onboarding_controller.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:waiting_staff_mgt/util/constants/colors.dart';
import 'package:waiting_staff_mgt/util/constants/size.dart';
import 'package:waiting_staff_mgt/util/device/device_utility.dart';


class OnBoardingDotNavigator extends StatelessWidget {
  const OnBoardingDotNavigator({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    
    final controller = OnBoardingController.instance;

    return Positioned(
      bottom: DeviceUtility.getBottomNavigationBarHeight() + 25,
      left: AppSize.defaultSpace,
      child: SmoothPageIndicator(
        controller: controller.pageController, 
        onDotClicked: controller.dotNavigationClick,
        count: 3,
        effect: ExpandingDotsEffect(activeDotColor: AppColors.darkerGrey, dotHeight: 5),
      ), 
    );
  }
}