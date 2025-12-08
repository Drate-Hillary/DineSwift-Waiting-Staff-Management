import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:waiting_staff_mgt/features/localization/screens/profile_setting.dart';
import 'package:waiting_staff_mgt/features/localization/screens/tables_screen.dart';
import 'package:waiting_staff_mgt/features/localization/screens/chat_screen.dart';
import 'package:waiting_staff_mgt/features/localization/screens/waiter_dashboard.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key, this.currentIndex = 0});

  final int currentIndex;

  List<Widget> get _screens => [
    const WaitingStaffDashboard(),
    const TablesScreen(),
    const ChatScreen(),
    const ProfileSetting(),
  ];

  void navigateToScreen(BuildContext context, int index) {
    if (index == currentIndex) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => BottomNavigation(currentIndex: index),
        transitionDuration: Duration.zero,
      ),
    );
  }

  Widget buildNavItem(BuildContext context, IconData icon, String label, int index) {
    final isActive = currentIndex == index;
    final color = isActive
        ? const Color.fromRGBO(19, 109, 236, 1)
        : const Color.fromRGBO(100, 116, 139, 1);

    return InkWell(
      onTap: () => navigateToScreen(context, index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 26, color: color),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.1),
              offset: Offset(0, -2),
              blurRadius: 4,
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                buildNavItem(context, Iconsax.home, 'Home', 0),
                buildNavItem(context, Icons.table_bar_outlined, 'Tables', 1),
                buildNavItem(context, Iconsax.message, 'Chat', 2),
                buildNavItem(context, Iconsax.user, 'Profile', 3),
              ],
            ),
          ),
        ),
      ),
    );
  }
}