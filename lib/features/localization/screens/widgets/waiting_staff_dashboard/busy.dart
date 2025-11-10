import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:waiting_staff_mgt/util/constants/image_strings.dart';

class BusyScreen extends StatelessWidget {
  const BusyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 252, 253, 254),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(73),
        child: buildHeader(context),
      ),
      body: Column(
        children: [
          // Main Content
          Expanded(
            child: Center(
              child: _buildMainCard(),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildHeader(BuildContext context) {
    return SafeArea(
      child: Container(
        height: 70,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(color: Color(0xFFE2E8F0), width: 1),
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Back Button
            Positioned(
              left: 38,
              child: IconButton(
                icon: const Icon(Iconsax.arrow_left),
                onPressed: () => Get.back(),
              ),
            ),
  
            // Title
            const Text(
              'Busy Schedule',
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.bold,
                fontSize: 17,
                color: Color(0xFF0F172A),
              ),
            ),
  
            // Profile Avatar
            Positioned(
              right: 30,
              child: CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage(ImageStrings.waitingStaff)
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainCard() {
    return Container(
      height: 420,
      width: 320,
      child: Column(
        children: [
          const SizedBox(height: 14),
          
          // Hourglass Icon
          buildHourglassCircle(),
          
          const SizedBox(height: 10),
          
          // Title & Description
          buildTextContent(),
          
          const SizedBox(height: 10),
          
          // Timer
          buildTimer(),
          const SizedBox(height: 20),
          
          // Button
          buildActionButton(),
          
        ],
      ),
    );
  }

  Widget buildHourglassCircle() {
    return Container(
      height: 96,
      width: 96,
      decoration: const BoxDecoration(
        color: Color(0xFFFEE2E2),
        shape: BoxShape.circle,
      ),
      child: const Center(
        child: Icon(
          Iconsax.clock,
          color: Color(0xFFDC2626),
          size: 40,
        ),
      ),
    );
  }

  Widget buildTextContent() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 34),
      child: Column(
        children: [
          Text(
            "I am Busy",
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.bold,
              fontSize: 28,
              color: Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: 12),
          Text(
            "I am not receiving new order assignments at the moment. My estimated availability is in:",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 18,
              color: Color(0xFF64748B),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTimer() {
    return const Text(
      "00:14:32",
      style: TextStyle(
        fontFamily: 'Inter',
        fontWeight: FontWeight.bold,
        fontSize: 45,
        color: Color(0xFFDC2626),
        letterSpacing: 2,
      ),
    );
  }

  Widget buildActionButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF28A745),
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          elevation: 0,
        ),
        onPressed: () {
          // Handle become available action
        },
        child: const Text(
          'Become Available Now',
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}