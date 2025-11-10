import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:waiting_staff_mgt/util/constants/colors.dart';
import 'package:waiting_staff_mgt/util/constants/image_strings.dart';

// --- Main Profile Screen Widget ---
// This is the main widget, now structured as a scrollable ListView.
class ProfileSetting extends StatelessWidget {
  const ProfileSetting({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(248, 249, 249, 1),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          children: <Widget>[
            // Section 1: Title
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Text(
                'Profile',
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins'),
              ),
            ),

            // Section 2: Profile Header
            // I've moved the header into its own clean widget.
            ProfileHeader(),

            SizedBox(height: 24),

            // Section 3: My Stats
            // The stats section is now a responsive 2-column grid.
            MyStatsSection(),

            SizedBox(height: 24),

            // Section 4: My Schedule
            // This is a Column with a title and list items.
            MyScheduleSection(),

            SizedBox(height: 24),

            // Section 5: Recent Deliveries
            // This is also a Column with a title and list items.
            RecentDeliveriesSection(),

            SizedBox(height: 24), // Extra padding at the bottom
          ],
        ),
      ),
    );
  }
}

// --- 1. Profile Header Widget ---
class ProfileHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // The Profile Image
        CircleAvatar(
          radius: 54, // 108px diameter
          backgroundImage: AssetImage(
            ImageStrings.waitingStaff
          ),
        ),
        SizedBox(width: 20),
        // The Text Content (use Expanded to fill remaining space)
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Name
              Text(
                'Alexandre Pato',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Color.fromRGBO(30, 41, 59, 1),
                ),
              ),
              SizedBox(height: 4),
              // Employee ID
              Text(
                'Employee ID: WTR-12345',
                style: TextStyle(
                  fontSize: 15,
                  color: Color.fromRGBO(100, 116, 139, 1),
                ),
              ),
              SizedBox(height: 8),
              // Email
              Row(
                children: [
                  // SvgPicture.asset('assets/images/vector.svg', width: 16, height: 16), // Uncomment when you have the correct icon
                  Icon(
                    Iconsax.message,
                    size: 16, 
                    color: AppColors.black
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'alex.pato@intellwaiter.com',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color.fromRGBO(30, 41, 59, 1),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              // Edit Profile Button
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  backgroundColor: Color.fromRGBO(226, 232, 240, 1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
                child: Text(
                  'Edit Profile',
                  style: TextStyle(
                    color: Color.fromRGBO(30, 41, 59, 1),
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// --- 2. My Stats Section Widget ---
class MyStatsSection extends StatelessWidget {
  const MyStatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'My Stats',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Color.fromRGBO(30, 41, 59, 1),
          ),
        ),
        SizedBox(height: 16),
        // A responsive grid that shows 2 columns.
        GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          shrinkWrap: true, // Important inside a ListView
          physics: NeverScrollableScrollPhysics(), // Disables grid scrolling
          children: <Widget>[
            // I've created a reusable StatCard widget for this.
            StatCard(
              title: 'Delivery',
              value: '124',
              icon: Iconsax.box, // Replaced placeholder
              iconColor: Color.fromRGBO(5, 84, 196, 1),
              backgroundColor: Color.fromRGBO(99, 102, 241, 0.2),
              borderColor: Color.fromRGBO(5, 8, 141, 1),
            ),
            StatCard(
              title: 'Customer Rating',
              value: '4.8 / 5',
              icon: Icons.star_border_outlined, // Replaced placeholder
              iconColor: Color.fromRGBO(245, 166, 35, 1),
              backgroundColor: Color.fromRGBO(245, 166, 35, 0.2),
            ),
            StatCard(
              title: 'Avg Turnaround',
              value: '15 min',
              icon: Icons.timer_outlined, // Replaced placeholder
              iconColor: Color.fromRGBO(99, 102, 241, 1),
              backgroundColor: Color.fromRGBO(191, 188, 188, 0.4),
            ),
            StatCard(
              title: 'Orders This Week',
              value: '128',
              icon: Icons.receipt_long_outlined, // Replaced placeholder
              iconColor: Color(0xFF102216),
              backgroundColor: Color.fromRGBO(20, 184, 166, 0.2),
            ),
          ],
        ),
      ],
    );
  }
}

// --- Reusable Stat Card Widget ---
class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final Color? borderColor; // Optional border color

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
        border: borderColor != null
          ? Border.all(color: borderColor!, width: 2)
          : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: iconColor, size: 25),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              color: Color.fromRGBO(100, 116, 139, 1),
            ),
          ),
        ],
      ),
    );
  }
}

// --- 3. My Schedule Section Widget ---
class MyScheduleSection extends StatelessWidget {
  const MyScheduleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'My Schedule',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w600,
          ),
        ),
        // I've used a standard Card widget for the background
        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Color.fromRGBO(229, 231, 235, 1)),
          ),
          child: Column(
            children: [
              ScheduleTile(
                day: 'Today',
                time: '5 PM - 10 PM',
                icon: Iconsax.calendar,
              ),
              Divider(height: 1, indent: 20, endIndent: 20),
              ScheduleTile(
                day: 'Tomorrow',
                time: '11 AM - 4 PM',
                icon: Iconsax.calendar,
              ),
            ],
          ),
        )
      ],
    );
  }
}

// --- Reusable Schedule Tile ---
class ScheduleTile extends StatelessWidget {
  final String day;
  final String time;
  final IconData icon;

  const ScheduleTile({
    super.key,
    required this.day,
    required this.time,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Color.fromRGBO(19, 236, 91, 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.green[800], size: 24),
          ),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                day,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 4),
              Text(
                time,
                style: TextStyle(
                  fontSize: 14,
                  color: Color.fromRGBO(156, 163, 175, 1),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

// --- 4. Recent Deliveries Section Widget ---
class RecentDeliveriesSection extends StatelessWidget {
  const RecentDeliveriesSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Deliveries',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w600,
          ),
        ),
        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Color.fromRGBO(229, 231, 235, 1)),
          ),
          child: Column(
            children: [
              DeliveryTile(
                order: 'Order #84521',
                date: 'Oct 26, 2023',
                icon: Icons.receipt_long_outlined,
              ),
              Divider(height: 1, indent: 20, endIndent: 20),
              DeliveryTile(
                order: 'Order #84519',
                date: 'Oct 26, 2023',
                icon: Icons.receipt_long_outlined,
              ),
              Divider(height: 1, indent: 20, endIndent: 20),
              DeliveryTile(
                order: 'Order #84512',
                date: 'Oct 25, 2023',
                icon: Icons.receipt_long_outlined,
              ),
            ],
          ),
        )
      ],
    );
  }
}

// --- Reusable Delivery Tile ---
class DeliveryTile extends StatelessWidget {
  final String order;
  final String date;
  final IconData icon;

  const DeliveryTile({
    super.key,
    required this.order,
    required this.date,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Color.fromRGBO(19, 236, 91, 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.green[800], size: 24),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  date,
                  style: TextStyle(
                    fontSize: 14,
                    color: Color.fromRGBO(156, 163, 175, 1),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 16),
          // Status Tag
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Color.fromRGBO(19, 236, 91, 0.2),
              borderRadius: BorderRadius.circular(9999),
            ),
            child: Text(
              'Completed',
              style: TextStyle(
                color: Color.fromRGBO(16, 34, 22, 1),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}