import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:waiting_staff_mgt/features/localization/screens/waiter_dashboard.dart';
import 'package:waiting_staff_mgt/util/constants/colors.dart';

class DeliveryCompletion extends StatelessWidget {
  const DeliveryCompletion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(73),
        child: DeliveryCompletionHeader(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Center(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF6F7F8),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 16),

                  // Completed Order Summary
                  CompletedOrderSummary(),

                  // Efficiency Score Card
                  EfficencyScoreCard(),

                  const SizedBox(height: 16),

                  // Customer Rating
                  CustomerRatings(),

                  const SizedBox(height: 16),

                  // Back to Home Button
                  BackButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CompletedOrderSummary extends StatelessWidget {
  const CompletedOrderSummary({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Completed Order Summary",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Color(0xFFE5E7EB)),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Order ID",
                      style: TextStyle(
                          fontSize: 14, color: Colors.grey),
                    ),
                    Text(
                      "ORD-789123",
                      style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Delivery Number",
                      style: TextStyle(
                        fontSize: 14, 
                        color: Colors.grey
                      ),
                    ),
                    Text(
                      "12",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500
                      ),
                    ),
                  ],
                ),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Time to Complete",
                      style: TextStyle(
                        fontSize: 14, 
                        color: Colors.grey
                      ),
                    ),
                    Text(
                      "5m 32s",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BackButton extends StatelessWidget {
  const BackButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      style: TextButton.styleFrom(
        backgroundColor: Colors.deepOrange.shade900,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: () {
        Get.offAll(() => const WaitingStaffDashboard());
      },
      icon: const Icon(
        Iconsax.arrow_left,
        color: AppColors.white,
      ),
      label: const Text(
        "Back to Home",
        style: TextStyle(
          fontSize: 16, 
          color: AppColors.white,
          fontWeight: FontWeight.w500
        ),
      ),
    );
  }
}

class CustomerRatings extends StatelessWidget {
  const CustomerRatings({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 408,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Color(0xFFE5E7EB)),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Latest Customer Rating",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              5,
              (index) => const Icon(
                Icons.star,
                color: Colors.amberAccent,
                size: 25,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "4.8 / 5.0",
            style: TextStyle(
              fontSize: 14, color: Colors.black54
            ),
            textAlign: TextAlign.center,
          ),
          const Text(
            "From last 10 orders",
            style: TextStyle(fontSize: 13, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class EfficencyScoreCard extends StatelessWidget {
  const EfficencyScoreCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 408,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Color(0xFFE5E7EB)),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Efficiency Score",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      height: 128,
                      width: 128,
                      child: CircularProgressIndicator(
                        value: 0.88,
                        strokeWidth: 10,
                        backgroundColor: Colors.grey.shade200,
                        color: Colors.orange.shade900,
                      ),
                    ),
                    const Text(
                      "88%",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  "Keep it up!",
                  style: TextStyle(
                    fontSize: 14, 
                    color: Colors.black54
                  ),
                ),
                const Text(
                  "Above average for this shift.",
                  style: TextStyle(
                    fontSize: 13, 
                    color: Colors.grey
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DeliveryCompletionHeader extends StatelessWidget {
  const DeliveryCompletionHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 73,
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Color(0xFFE5E7EB)),
        ),
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.arrow_back, color: AppColors.black),
            ),
          ),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Iconsax.receipt, color: AppColors.black),
                SizedBox(width: 8),
                Text(
                  'Delivery Complete!',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
