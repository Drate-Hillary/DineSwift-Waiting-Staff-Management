import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:waiting_staff_mgt/features/localization/screens/widgets/chat/chat.dart';
import 'package:waiting_staff_mgt/util/constants/colors.dart';
import 'package:waiting_staff_mgt/util/constants/image_strings.dart';

class CustomerChatHub extends StatefulWidget {
  const CustomerChatHub({super.key});

  @override
  State<CustomerChatHub> createState() => _CustomerChatHubState();
}

class _CustomerChatHubState extends State<CustomerChatHub> {
  int selectedTabIndex = 0; // 0 for Live Chat, 1 for Customer History

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: buildHeader(context)
      ),
      body: SafeArea(
        child: Column(
          children: [
            
            // Tabs
            buildTabBar(),
            
            // Content based on selected tab
            Expanded(
              child: buildCurrentTabContent(),
            ),
            
            // Back to Chat Selection
            buildBackToSelection(),
          ],
        ),
      ),
    );
  }

  Widget buildTabBar() {
    return Container(
      height: 54,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Color(0xFFE5E7EB)),
        ),
      ),
      child: Row(
        children: [
          // Live Chat Tab
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedTabIndex = 0;
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: selectedTabIndex == 0 
                          ? const Color(0xFF136DEC) 
                          : Colors.transparent,
                      width: 3,
                    ),
                  ),
                ),
                child: Center(
                  child: Text(
                    "Live Chat",
                    style: TextStyle(
                      color: selectedTabIndex == 0 
                          ? const Color(0xFF136DEC) 
                          : Colors.grey[600],
                      fontWeight: selectedTabIndex == 0 
                          ? FontWeight.bold 
                          : FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          // Customer History Tab
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedTabIndex = 1;
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: selectedTabIndex == 1 
                          ? const Color(0xFF136DEC) 
                          : Colors.transparent,
                      width: 3,
                    ),
                  ),
                ),
                child: Center(
                  child: Text(
                    "Customer History",
                    style: TextStyle(
                      color: selectedTabIndex == 1 
                          ? const Color(0xFF136DEC) 
                          : Colors.grey[600],
                      fontWeight: selectedTabIndex == 1 
                          ? FontWeight.bold 
                          : FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCurrentTabContent() {
    switch (selectedTabIndex) {
      case 0: // Live Chat
        return buildLiveChatContent();
      case 1: // Customer History
        return buildCustomerHistoryContent();
      default:
        return buildLiveChatContent();
    }
  }

  Widget buildLiveChatContent() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Table 12 - Active Chat
          buildChatCard(
            tableNumber: 12,
            message: "Can I get another Coke",
            isActive: true,
            onTap: () {
              Get.to(()=> Chat());
            },
          ),
          
          const SizedBox(height: 16),
          
          // Table 8 - Inactive Chat
          buildChatCard(
            tableNumber: 8,
            message: "Everything is good",
            isActive: false,
            onTap: () {
              Get.to(()=> Chat());
            },
          ),
          
          const SizedBox(height: 16),
          
          // Table 5 - Active Chat
          buildChatCard(
            tableNumber: 5,
            message: "Ready to order",
            isActive: true,
            onTap:() {

            }
          ),
        ],
      ),
    );
  }

  Widget buildCustomerHistoryContent() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Recent Conversations",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 16),
          
          // Historical chat cards
          buildHistoryChatCard(
            tableNumber: 12,
            date: "Today, 2:30 PM",
            lastMessage: "Thanks for the great service!",
            status: "Completed",
          ),
          
          const SizedBox(height: 12),
          
          buildHistoryChatCard(
            tableNumber: 8,
            date: "Yesterday, 7:15 PM",
            lastMessage: "Can we get the check please?",
            status: "Completed",
          ),
          
          const SizedBox(height: 12),
          
          buildHistoryChatCard(
            tableNumber: 15,
            date: "Oct 12, 6:45 PM",
            lastMessage: "Do you have vegan options?",
            status: "Completed",
          ),
        ],
      ),
    );
  }

  Widget buildHistoryChatCard({
    required int tableNumber,
    required String date,
    required String lastMessage,
    required String status,
  }) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE2E8F0)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Table Number
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Center(
                child: Text(
                  tableNumber.toString(),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),
            ),
            
            const SizedBox(width: 16),
            
            // Message Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Text(
                        "Table $tableNumber",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF0F172A),
                        ),
                      ),                      
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    lastMessage,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF64748B),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  Text(
                    date,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(width: 12),
            
            // Status Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFD1FAE5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                status,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF065F46),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Keep the existing _buildHeader, _buildChatCard, and _buildBackToSelection methods
  Widget buildHeader(BuildContext context) {
    return SafeArea(
      child: Container(
        height: 73,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(color: Color(0xFFE2E8F0)),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      child: const Icon(
                        Iconsax.arrow_left,
                        size: 20,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    "Chat With",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
              const CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage(
                  ImageStrings.waitingStaff
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildChatCard({
    required int tableNumber,
    required String message,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: isActive ? const Color(0x1A136DEC) : Colors.white,
          border: Border.all(color: const Color(0xFFCBD5E1)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const SizedBox(width: 16),
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: isActive 
                    ? const Color(0x1A136DEC) 
                    : const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Center(
                child: Text(
                  tableNumber.toString(),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isActive ? const Color(0xFF136DEC) : const Color(0xFF0F172A),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Table $tableNumber",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF64748B),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (isActive) ...[
              const SizedBox(width: 16),
              IconButton(
                icon: const Icon(
                  Iconsax.arrow_right_1,
                  color: Color(0xFF136DEC),
                ),
                onPressed: onTap,
              ),
              const SizedBox(width: 16),
            ] else ...[
              const SizedBox(width: 24),
            ],
          ],
        ),
      ),
    );
  }

  Widget buildBackToSelection() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: GestureDetector(
        onTap: () {
          // Handle back to chat selection
        },
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Iconsax.arrow_left,
              size: 16,
              color: Color(0xFF136DEC),
            ),
            SizedBox(width: 8),
            Text(
              "Back to Chat Selection",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFF136DEC),
              ),
            ),
          ],
        ),
      ),
    );
  }
}