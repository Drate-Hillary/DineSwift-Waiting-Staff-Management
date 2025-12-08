import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:iconsax/iconsax.dart';
import 'package:waiting_staff_mgt/features/authentication/screens/login/login_screen.dart';
import 'package:waiting_staff_mgt/features/localization/screens/tables_screen.dart';
import 'package:waiting_staff_mgt/features/localization/screens/widgets/orders/deliveries.dart';
import 'package:waiting_staff_mgt/features/localization/screens/widgets/orders/orders.dart';
import 'package:waiting_staff_mgt/features/localization/screens/widgets/waiting_staff_dashboard/availability.dart';
import 'package:waiting_staff_mgt/features/localization/screens/widgets/waiting_staff_dashboard/busy.dart';
import 'package:waiting_staff_mgt/services/auth_service.dart';
import 'package:waiting_staff_mgt/util/constants/colors.dart';
import 'package:waiting_staff_mgt/util/constants/text_strings.dart';

// Enum to manage the state of the staff status selector
enum StaffStatus { available, onBreak, busy }

class WaitingStaffDashboard extends StatefulWidget {
  const WaitingStaffDashboard({super.key});

  @override
  WaitingStaffDashboardState createState() => WaitingStaffDashboardState();
}

class WaitingStaffDashboardState extends State<WaitingStaffDashboard> {
  StaffStatus currentStatus = StaffStatus.onBreak;
  String userName = 'Loading...';
  String? userImage;
  String employee_id = '';


  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  void loadUserData() {
    final storage = GetStorage();
    setState(() {
      userName = storage.read('user_name');
      userImage = storage.read('user_image');
      employee_id = storage.read('employee_id');
    });
  }

  Widget buildStatusSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white.withAlpha(70),
          border: Border.all(color: Color.fromRGBO(203, 213, 225, 1), width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: StaffStatus.values.map((status) {
            final isSelected = currentStatus == status;
            final text = status
                .toString()
                .split('.')
                .last
                .replaceAllMapped(
                  RegExp(r'(^.)|\s(.)'),
                  (match) => match.group(0)!.toUpperCase(),
                );

            return Expanded(
              child: Padding(
                padding: const EdgeInsets.all(6.0),
                child: InkWell(
                  onTap: () {
                    
                    if (status == StaffStatus.available) {
                      Navigator.push(context,
                        MaterialPageRoute(builder: (context) => const Availability()), 
                      );
                    }else if (status == StaffStatus.busy) {
                      Navigator.push(context,
                        MaterialPageRoute(builder: (context) => const BusyScreen()), 
                      );
                    }else{
                      setState(() {
                        currentStatus = status;
                      });
                    }
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    decoration: isSelected
                        ? BoxDecoration(
                            color: Colors.deepOrange.shade700,
                            borderRadius: BorderRadius.circular(8),
                          )
                        : null,
                    alignment: Alignment.center,
                    child: Text(
                      text,
                      style: TextStyle(
                        fontSize: 14,
                        color: isSelected
                            ? Colors.white
                            : Color.fromRGBO(100, 116, 139, 1),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // Reusable widget for the Table Layout action card
  Widget buildTableLayoutCard() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Color.fromRGBO(229, 231, 235, 1), width: 1),
      ),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: <Widget>[
            CircleAvatar(
              radius: 24,
              backgroundColor: Color.fromRGBO(19, 109, 236, 0.1),
              child: Icon(
                Icons.grid_view,
                color: Color.fromRGBO(19, 109, 236, 1),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Table Layout',
                    style: TextStyle(
                      color: Color.fromRGBO(30, 41, 59, 1),
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'View restaurant floor plan',
                    style: TextStyle(
                      color: Color.fromRGBO(100, 116, 139, 1),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: (){
                Get.to(()=> TablesScreen());
              }, 
              icon: Icon(
                Iconsax.arrow_right_1,
                color: Color.fromRGBO(100, 116, 139, 1),
              )
            )
          ],
        ),
      ),
    );
  }

  // Reusable widget for a single Active Batch item
  Widget buildActiveBatchCard({
    required String tableNumber,
    required String timeAgo,
    required String status,
    required Color statusColor,
    required double progress,
    required int items,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Color.fromRGBO(229, 231, 235, 1), width: 1),
      ),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Table $tableNumber • $timeAgo',
                      style: TextStyle(
                        color: Color.fromRGBO(100, 116, 139, 1),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      status,
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Text(
                  '$items items',
                  style: TextStyle(
                    color: Color.fromRGBO(100, 116, 139, 1),
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Progress Bar
            ClipRRect(
              borderRadius: BorderRadius.circular(9999),
              child: LinearProgressIndicator(
                value: progress, // 0.0 to 1.0
                backgroundColor: Color.fromRGBO(226, 232, 240, 1),
                valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                minHeight: 8,
              ),
            ),
            const SizedBox(height: 16),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(context, 
                        MaterialPageRoute(builder: (context) => const OrderDetailsScreen()), 
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Color.fromRGBO(51, 65, 85, 1),
                      backgroundColor: Color.fromRGBO(226, 232, 240, 1),
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 10),
                    ),
                    child: Text(
                      'View Details',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.check_circle_outline,
                      size: 20,
                      color: Colors.white,
                    ),
                    label: Text(
                      'Served',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromRGBO(19, 109, 236, 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildDashboardBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SizedBox(height: 16),

        // 1. Staff Status Selector
        buildStatusSelector(),
        const SizedBox(height: 24),

        // 2. Table Layout Card
        buildTableLayoutCard(),
        const SizedBox(height: 32),

        // 3. Active Batches Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'My Active Orders',
            style: TextStyle(
              color: Color.fromRGBO(30, 41, 59, 1),
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 8),

        // 4. Scrollable List of Batches
        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              buildActiveBatchCard(
                tableNumber: '8',
                timeAgo: '3 mins ago',
                status: 'Ready for Pickup',
                statusColor: AppColors.emeraldGreen,
                progress: 1.0,
                items: 2,
              ),
              buildActiveBatchCard(
                tableNumber: '14',
                timeAgo: '12 mins ago',
                status: 'Preparing',
                statusColor: Color.fromRGBO(245, 158, 11, 1),
                progress: 0.45,
                items: 4,
              ),
              buildActiveBatchCard(
                tableNumber: '21',
                timeAgo: '25 mins ago',
                status: 'Alert: Long Wait',
                statusColor: Color.fromRGBO(239, 68, 68, 1),
                progress: 0.60,
                items: 6,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- Main Widget Build ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(248, 250, 252, 1),
      appBar: AppBar(
        automaticallyImplyLeading: false, // Prevents a back button if it's the root screen
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 64,
        title: Row(
          children: <Widget>[
            CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.primaryColor,
              child: userImage == null ? Text(
                userName.isNotEmpty ? userName[0].toUpperCase() : '',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ) : null,
            ),
            const SizedBox(width: 12),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userName,
                  style: TextStyle(
                    color: Color.fromRGBO(30, 41, 59, 1),
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  employee_id,
                  style: TextStyle(
                    color: AppColors.darkerGrey.withAlpha(10),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                )
              ],
            )
          ],
        ),
        actions: <Widget>[
          Stack(
            children: [
              Row(
                children: [
                  IconButton(
                    icon: Icon(
                      Iconsax.notification,
                      color: Color.fromRGBO(30, 41, 59, 1),
                      size: 28,
                    ),
                    onPressed: () {
                      
                    },
                  ),

                  const SizedBox(width: 8),

                  
                ],
              ),

              // Notification badge
              Positioned(
                right: 8,
                top: 4,
                child: Container(
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(239, 68, 68, 1),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  constraints: BoxConstraints(minWidth: 18, minHeight: 18),
                  child: Text(
                    '3',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: AppColors.error
            ),
            onPressed: () async {
              await AuthService.logout();
              Get.offAll(() => const LoginScreen());
            },
            tooltip: TextStrings.logout,
            icon: Icon(
              Iconsax.logout_1,
              color: AppColors.white,
              size: 22,
            )
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: buildDashboardBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(()=> Deliveries());
        },
        backgroundColor: AppColors.primaryColor,
        shape: const CircleBorder(),
        tooltip: 'Deliveries',
        child: const Icon(
          Iconsax.box,
          color: Colors.white,
        ),
      ),
    );
  }

}
