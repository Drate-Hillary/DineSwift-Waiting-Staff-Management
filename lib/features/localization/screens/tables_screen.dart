import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:waiting_staff_mgt/features/localization/screens/widgets/orders/orders.dart';
import 'package:waiting_staff_mgt/util/constants/image_strings.dart';

// --- ENUMS & HELPER FUNCTIONS (Top Level) ---

enum TableStatus {
  available,
  occupied,
  needsService,
  reserved,
}

Color _getStatusColor(TableStatus status) {
  switch (status) {
    case TableStatus.available:
      return const Color(0xFF28A745); // Green
    case TableStatus.occupied:
      return const Color(0xFF17A2B8); // Cyan
    case TableStatus.needsService:
      return const Color(0xFFFFC107); // Amber/Yellow
    case TableStatus.reserved:
      return const Color(0xFF6C757D); // Gray
  }
}

String _getStatusLabel(TableStatus status) {
  switch (status) {
    case TableStatus.available:
      return "Available";
    case TableStatus.occupied:
      return "Occupied";
    case TableStatus.needsService:
      return "Needs Service";
    case TableStatus.reserved:
      return "Reserved";
  }
}

// --- MAIN SCREEN WIDGET ---

class TablesScreen extends StatelessWidget {
  const TablesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8FAFC),
      
      appBar: PreferredSize( // Adjust PreferredSize to match Header's height
        preferredSize: const Size.fromHeight(73), 
        child: const Header()
      ),

      body: Column(
        children: [
          SizedBox(height: 16),

          // 2. Main Content Stack
          Expanded(

            child: Stack(
              alignment: Alignment.center,
              children: [
                // Table Layout Grid
                SingleChildScrollView(
                  child: Column(
                    children: const [
                      TableGrid(),
                      SizedBox(height: 16),
                      BottomCard(),
                      SizedBox(height: 16),
                    ],
                  ),
                ),
                
                // Legend - Positioned 180px from bottom (above the card)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Legend(),
                ),
                
                
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- SUB-WIDGETS ---

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: 73,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(color: Color(0xFFE2E8F0)),
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              left: 24,
              child: IconButton(
                icon: const Icon(Iconsax.box_tick4),
                onPressed: () => Get.back(),
                iconSize: 24,
                color: const Color(0xFF0F172A), 
              )
            ),
            // Title
            const Text(
              'Table Arrangement',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Color(0xFF0F172A),
              ),
            ),
  
            // Profile Avatar
            Positioned(
              right: 24,
              child: CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage(ImageStrings.waitingStaff),
              )
            )
          ],
        ),
      ),
    );
  }
}

class TableGrid extends StatelessWidget {
  const TableGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: Center(
        child: Wrap(
          spacing: 20,
          runSpacing: 20,
          alignment: WrapAlignment.center,
          children: const [
            // Rectangular Tables
            TableBox(number: 1, status: TableStatus.available, dashed: true),
            TableBox(number: 2, status: TableStatus.occupied),
            TableBox(number: 3, status: TableStatus.available, dashed: true),
            TableBox(number: 4, status: TableStatus.needsService),
            TableBox(number: 5, status: TableStatus.reserved),
            TableBox(number: 6, status: TableStatus.available, dashed: true),
            
            // Round Tables
            RoundTable(number: 7, status: TableStatus.available, dashed: true),
            RoundTable(number: 8, status: TableStatus.occupied),
            RoundTable(number: 9, status: TableStatus.occupied),
            RoundTable(number: 10, status: TableStatus.available, dashed: true),
            
            // Large Tables
            TableBox(number: 11, status: TableStatus.occupied, width: 150, height: 79),
            TableBox(number: 12, status: TableStatus.needsService, width: 150, height: 79),
          ],
        ),
      ),
    );
  }
}

class TableBox extends StatelessWidget {
  final int number;
  final TableStatus status;
  final bool dashed;
  final double width;
  final double height;

  const TableBox({
    super.key,
    required this.number,
    required this.status,
    this.dashed = false,
    this.width = 80,
    this.height = 90,
  });

  @override
  Widget build(BuildContext context) {
    final color = _getStatusColor(status);
    
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        border: Border.all(
          color: color,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          '$number',
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

class RoundTable extends StatelessWidget {
  final int number;
  final TableStatus status;
  final bool dashed;

  const RoundTable({
    super.key,
    required this.number,
    required this.status,
    this.dashed = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = _getStatusColor(status);
    
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        border: Border.all(color: color, width: 2),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          '$number',
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

class Legend extends StatelessWidget {
  const Legend({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            LegendItem(status: TableStatus.available),
            LegendItem(status: TableStatus.occupied),
            LegendItem(status: TableStatus.needsService),
            LegendItem(status: TableStatus.reserved),
          ],
        ),
      ),
    );
  }
}

class LegendItem extends StatelessWidget {
  final TableStatus status;
  
  const LegendItem({
    super.key,
    required this.status
  });

  @override
  Widget build(BuildContext context) {
    final color = _getStatusColor(status);
    final label = _getStatusLabel(status);
    
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF475569),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class BottomCard extends StatelessWidget {
  const BottomCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Header Row
          Row(
            children: [
              const Text(
                "Table 12",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Color(0xFF0F172A),
                ),
              ),
              const Spacer(),
              // Status Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0x33FFC107), // Yellow with opacity
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: const Text(
                  "Needs Cleaning",
                  style: TextStyle(
                    color: Color(0xFFFFC107),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Removed SizedBox to prevent overflow, relying on mainAxisAlignment.spaceBetween
          // Bottom Row
          Row(
            children: [
              const Text(
                "Assigned: David B.",
                style: TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF007BFF),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  minimumSize: const Size(117, 40),
                ),
                onPressed: () {
                  Get.to(()=> OrderDetailsScreen());
                },
                child: const Text(
                  "View Details",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}