// delivery_notification_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:waiting_staff_mgt/features/localization/screens/widgets/orders/delivery_route.dart';
import 'package:waiting_staff_mgt/util/constants/colors.dart';
import 'package:waiting_staff_mgt/util/constants/image_strings.dart';

// Constants
// Note: These Figma URLs are not valid image sources and will cause errors.
const String imgGroup = 'https://www.figma.com/api/mcp/asset/e204aed9-09e3-493b-a7c5-c5eb25ab8f9e';
const String imgFrame = 'https://www.figma.com/api/mcp/asset/4d356932-31e1-4642-8aa3-91a311cb6564';

class Deliveries extends StatelessWidget {
  const Deliveries({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: const Size.fromHeight(73),
        child: Header(),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: SizedBox(
            child: const Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: NotificationContent(),
            ),
          ),
        ),
      ),
    );
  }
}

class NotificationContent extends StatelessWidget {
  const NotificationContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        TimerSection(),
        OrderInfo(),
        AddressSection(),
        OrderSummary(),
        EstimatedTotal(),
        ActionButtons(),
      ],
    );
  }
}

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
                icon: const Icon(Iconsax.arrow_left),
                onPressed: () => Get.back(),
                iconSize: 24,
                color: const Color(0xFF0F172A), 
              )
            ),
            // Title
            const Text(
              'New Delivery Order',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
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

class TimerSection extends StatelessWidget {
  const TimerSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Accept within:',
            style: TextStyle(fontSize: 13.8, color: Colors.black),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: TimerBox('00', 'Hours')),
              const SizedBox(width: 8),
              Expanded(child: TimerBox('00', 'Minutes')),
              const SizedBox(width: 8),
              Expanded(
                child: TimerBox(
                  '45',
                  'Seconds',
                  bg: const Color.fromRGBO(16, 185, 129, 0.12),
                  textColor: Colors.green[700],
                ),
              ),
            ],
            
          ),
        ],
      ),
    );
  }
}

class TimerBox extends StatelessWidget {
  final String value;
  final String label;
  final Color? bg;
  final Color? textColor;

  const TimerBox(
    this.value,
    this.label, {
    super.key,  
    this.bg, 
    this.textColor
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 64,
          decoration: BoxDecoration(
            color: bg ?? const Color(0xFFF8FAFB),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          alignment: Alignment.center,
          child: Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 28,
              color: textColor ?? Colors.black87,
            ),
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}

class OrderInfo extends StatelessWidget {
  const OrderInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFe6e7eb))),
      ),
      child: const Column(
        children: [
          SizedBox(height: 12),
          InfoRow(label: 'Order Number', value: '#12045'),
          SizedBox(height: 10),
          InfoRow(label: 'Customer Name', value: 'John Doe'),
          SizedBox(height: 12),
          InfoRow(label: 'Phone Number', value: '+256 123456789')
        ],
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const InfoRow({
    super.key, 
    required this.label, 
    required this.value
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class AddressSection extends StatelessWidget {
  const AddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 25,
            height: 25,
            margin: const EdgeInsets.only(right: 12),
            child: const Icon(
              Iconsax.location,
              color: AppColors.primaryColor,
            ),
          ),
          const Expanded(
            child: Text(
              '123 Main St, Anytown, USA',
              style: TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Order Summary',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFF7F8FA),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: const Column(
              children: [
                OrderLine(name: '2x Classic Burger', price: '\$19.00'),
                OrderLine(name: '1x Large Fries', price: '\$4.50'),
                OrderLine(name: '1x Soda', price: '\$2.00'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OrderLine extends StatelessWidget {
  final String name;
  final String price;

  const OrderLine({super.key, required this.name, required this.price});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              name,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ),
          Text(
            price,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          )
        ],
      ),
    );
  }
}

class EstimatedTotal extends StatelessWidget {
  const EstimatedTotal({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          SizedBox(height: 18),
          TotalBar(),
          SizedBox(height: 18),
        ],
      ),
    );
  }
}

class TotalBar extends StatelessWidget {
  const TotalBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'Estimated Total',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          const Icon(
            Iconsax.wallet,
            color: Colors.grey,
          ),
          const SizedBox(width: 12),
          const Text(
            '\$35.50',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          ButtonsRow(),
          SizedBox(height: 12),
        ],
      ),
    );
  }
}

class ButtonsRow extends StatelessWidget {
  const ButtonsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: Colors.red.withOpacity(0.35), width: 2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () {
              // decline action
            },
            child: const Text(
              'Decline Delivery',
              style: TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green[600],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () {
              Get.to(()=> DeliveryRoute());
            },
            child: const Text(
              'Accept Delivery',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}