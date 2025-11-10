import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:waiting_staff_mgt/util/constants/colors.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade100),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Iconsax.arrow_left),
                    color: Colors.black,
                    onPressed: () {
                      Get.back();
                    },
                  ),
                  Text(
                    "Order #1254",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(width: 32), // spacer
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Status",
                    style: TextStyle(fontSize: 14, color: Colors.grey)),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: const Text(
                    "In Progress",
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.deepOrange),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Customer Info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: InfoTile(title: "Customer Name", value: "Alex Doe")),
                      SizedBox(width: 8),
                      Expanded(child: InfoTile(title: "Table Number", value: "Table 7")),
                    ],
                  ),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: InfoTile(title: "Placed At", value: "18:42")),
                      SizedBox(width: 8),
                      Expanded(child: InfoTile(title: "Phone Number", value: "+256 123456789")),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Order Items
            const Text(
              "Order Items",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _OrderItem(
                    image:
                        "https://www.figma.com/api/mcp/asset/a29b3976-bbef-4458-b833-484b73c716a3",
                    title: "Classic Burger",
                    price: "UgX 8,000",
                    quantity: "x 1",
                    note: "No onions, well done.",
                  ),
                  const Divider(),
                  _OrderItem(
                    image:
                        "https://www.figma.com/api/mcp/asset/49792ccc-0b1d-49b1-92a0-6ba92cb2a49e",
                    title: "Crispy Fries",
                    price: "UgX 8,000",
                    quantity: "x 1",
                  ),
                  const Divider(),
                  _OrderItem(
                    image:
                        "https://www.figma.com/api/mcp/asset/1a0e97a3-ad01-4f39-b7ae-3fe152140b48",
                    title: "Coca-Cola",
                    price: "Ugx 1500",
                    quantity: "x 2",
                    note: "Allergy: Peanuts (cross-contamination)",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Totals
            const Text(
              "Totals",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Total",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "UgX 19,500",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InfoTile extends StatelessWidget {
  final String title;
  final String value;
  const InfoTile({
    super.key,
    required this.title, 
    required this.value
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 13, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(value,
            style: const TextStyle(
              fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black)),
      ],
    );
  }
}

class _OrderItem extends StatelessWidget {
  final String image;
  final String title;
  final String price;
  final String quantity;
  final String? note;

  const _OrderItem({
    required this.image,
    required this.title,
    required this.price,
    required this.quantity,
    this.note,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(image, width: 60, height: 60, fit: BoxFit.cover),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87)),
                  const SizedBox(height: 4),
                  Text(price,
                      style:
                          const TextStyle(fontSize: 14, color: Colors.grey)),
                ],
              ),
            ),
            Text(quantity,
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87)),
          ],
        ),
        if (note != null) ...[
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              note!,
              style: const TextStyle(
                  color: Colors.red, fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
        ]
      ],
    );
  }
}
