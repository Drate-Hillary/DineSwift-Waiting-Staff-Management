import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:waiting_staff_mgt/features/localization/screens/widgets/orders/delivery_verification.dart';
import 'package:waiting_staff_mgt/util/constants/colors.dart';

class DeliveryRoute extends StatelessWidget {
  const DeliveryRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(73),
        child: DeliveryRouteHeader(),
      ),
      body: SafeArea(
        child: Container(
          child: Column(
            children: [
              
              const DeliveryMap(),
              // Delivery stops header
              DeliveryHeader(),
              const SizedBox(height: 8),
              // List of stops (scrollable)
              DeliveryList(),
              // Bottom action area (big button)
              DeliveryConfirmationCode(),
            ],
          ),
        ),
      ),
    );
  }
}

class DeliveryConfirmationCode extends StatelessWidget {
  const DeliveryConfirmationCode({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: (){
        Get.to(()=> DeliveryVerification());
      },
      style: ElevatedButton.styleFrom(
        
        backgroundColor: Colors.orange.shade900,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
      ), 
      child: Text(
        'Verify Delivery',
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
        textAlign: TextAlign.center,  
      ),
    );
  }
}

class DeliveryList extends StatelessWidget {
  const DeliveryList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView(
          padding: const EdgeInsets.only(bottom: 16),
          children: const [
            DeliveryStopCard(
              index: 1,
              title: 'Deliver to Sarah J. in Bukoto',
              itemsInfo: '2 items',
              status: StopStatus.pending,
              trailingLabel: 'On Delivery',
            ),
            SizedBox(height: 8),
            DeliveryStopCard(
              index: 2,
              title: 'Deliver to John K. in Nakasero',
              itemsInfo: '1 item',
              status: StopStatus.pendingSoft,
              trailingLabel: 'Pending',
            ),
            SizedBox(height: 8),
            DeliveryStopCard(
              index: 3,
              title: 'Delivered to Chloe',
              itemsInfo: '2 items',
              status: StopStatus.delivered,
              trailingLabel: '✓',
            ),
          ],
        ),
    );
  }
}

class DeliveryHeader extends StatelessWidget {
  const DeliveryHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: const [
          Expanded(
            child: Text(
              'Delivery Stops (3)',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DeliveryMap extends StatefulWidget {
  const DeliveryMap({
    super.key,
  });

  @override
  State<DeliveryMap> createState() => _DeliveryMapState();
}

class _DeliveryMapState extends State<DeliveryMap> {
  List<LatLng> routePoints = [];
  bool isLoadingRoute = true;

  final List<LatLng> deliveryStops = [
    const LatLng(0.3476, 32.5825),
    const LatLng(0.3136, 32.5811),
    const LatLng(0.3163, 32.5822),
  ];

  final List<Marker> markers = [
    Marker(
      point: const LatLng(0.3476, 32.5825),
      child: const Icon(Icons.location_pin, color: Colors.red, size: 40),
    ),
    Marker(
      point: const LatLng(0.3136, 32.5811),
      child: const Icon(Icons.location_pin, color: Colors.orange, size: 40),
    ),
    Marker(
      point: const LatLng(0.3163, 32.5822),
      child: const Icon(Icons.location_pin, color: Colors.green, size: 40),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _fetchRoute();
  }

  Future<void> _fetchRoute() async {
    try {
      final roadPoints = <LatLng>[];

      for (int i = 0; i < deliveryStops.length - 1; i++) {
        final start = deliveryStops[i];
        final end = deliveryStops[i + 1];
        
        final url = Uri.parse(
          'https://router.project-osrm.org/route/v1/driving/${start.longitude},${start.latitude};${end.longitude},${end.latitude}?overview=full&geometries=geojson',
        );

        final response = await http.get(url);
        
        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          final coordinates = data['routes'][0]['geometry']['coordinates'] as List;
          
          for (var coord in coordinates) {
            roadPoints.add(LatLng(coord[1], coord[0]));
          }
        }
      }

      setState(() {
        routePoints = roadPoints.isNotEmpty ? roadPoints : deliveryStops;
        isLoadingRoute = false;
      });
    } catch (e) {
      setState(() {
        routePoints = deliveryStops;
        isLoadingRoute = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      margin: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: FlutterMap(
          options: const MapOptions(
            initialCenter: LatLng(0.3276, 32.5825),
            initialZoom: 13.0,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.waiting_staff_mgt',
            ),
            PolylineLayer(
              polylines: [
                Polyline(
                  points: routePoints,
                  strokeWidth: 5,
                  color: Colors.orange.shade900,
                  borderStrokeWidth: 2,
                  borderColor: Colors.white,
                ),
              ],
            ),
            MarkerLayer(markers: markers),
          ],
        ),
      ),
    );
  }

  Widget buildFallbackMap() {
    return Container(
      color: Colors.grey.shade100,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.map, size: 60, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          Text(
            'Delivery Route Map',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '3 delivery stops in Kampala',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }
}

class SearchAddress extends StatelessWidget {
  const SearchAddress({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: TextField(
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
          hintText: 'Search address...',
          hintStyle: TextStyle(
            fontSize: 14,
            color: AppColors.black,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: Colors.grey.shade600,
            size: 20,
          ),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.orange.shade600),
          )
        ),
      ),
    );
  }
}

class DeliveryRouteHeader extends StatelessWidget {
  const DeliveryRouteHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 73,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      color: AppColors.white,
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Iconsax.arrow_left),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Order #105 - Delivery',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 17.25,
                color: Color(0xFF0F172A),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum StopStatus { pending, pendingSoft, delivered }

class DeliveryStopCard extends StatelessWidget {
  final int index;
  final String title;
  final String itemsInfo;
  final StopStatus status;
  final String trailingLabel;

  const DeliveryStopCard({
    super.key,
    required this.index,
    required this.title,
    required this.itemsInfo,
    required this.status,
    required this.trailingLabel,
  });

  Color get _leftColor {
    switch (status) {
      case StopStatus.pending:
        return Colors.orange.shade600;
      case StopStatus.pendingSoft:
        return Colors.orange.shade200;
      case StopStatus.delivered:
        return Colors.green.shade600;
      default:
        return Colors.grey.shade700;
    }
  }

  Color get _chipBg {
    switch (status) {
      case StopStatus.pending:
        return Colors.orange.withOpacity(0.2);
      case StopStatus.pendingSoft:
        return Colors.orange.withOpacity(0.15);
      case StopStatus.delivered:
      default:
        return Colors.green.withOpacity(0.18);
    }
  }

  Color get _chipText {
    switch (status) {
      case StopStatus.pending:
      case StopStatus.pendingSoft:
        return Colors.orange.shade600;
      case StopStatus.delivered:
      default:
        return Colors.green.shade600;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border(
          left: BorderSide(
            width: 4,
            color: status == StopStatus.pending
                ? Colors.orange.shade500
                : Colors.transparent,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(2),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // left indicator with number
          Container(
            width: 40,
            height: 40,
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _leftColor,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Center(
              child: Text(
                index.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),

          // Info column
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(6, 16, 6, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15.8,
                      fontWeight: status == StopStatus.delivered
                          ? FontWeight.w600
                          : FontWeight.w400,
                      color: status == StopStatus.delivered
                          ? Colors.black87
                          : Colors.grey.shade800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    itemsInfo,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _chipBg,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      status == StopStatus.delivered
                          ? 'Delivered'
                          : (status == StopStatus.pending
                                ? 'Pending Delivery'
                                : 'Pending'),
                      style: TextStyle(
                        color: _chipText,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Trailing label / action
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: SizedBox(
              width: 80,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    trailingLabel,
                    style: TextStyle(
                      fontSize: 12,
                      color: status == StopStatus.delivered
                        ? Colors.green.shade600
                        : Colors.orange.shade600,
                    ),
                  ),
                  if (status != StopStatus.delivered) ...[
                    const SizedBox(height: 8),
                    IconButton(
                      onPressed: () { /* TODO: Implement call functionality */ },
                      icon: Icon(Iconsax.call, color: Colors.orange.shade700),
                    ),
                  ]
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
