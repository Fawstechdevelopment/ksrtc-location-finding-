// screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:ksrtc_location_finding/buscard.dart';
import 'package:ksrtc_location_finding/live_bus_map.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'KSRTC LiveTrack',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green[800],
              ),
            ),
            Text(
              'Real-time bus tracking',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.help_outline), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search routes, bus numbers, stops...',
                  prefixIcon: const Icon(Icons.search),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Quick Actions
            const SizedBox(height: 20),

            // Live Map Section
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const LiveBusMapPreview(),
            ),

            const SizedBox(height: 20),

            // Nearby Buses Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Nearby Buses',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'View All',
                    style: TextStyle(color: Colors.green[700]),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Bus List
            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                BusCard(
                  busNumber: 'KL-15-1234',
                  route: 'Kochi - Trivandrum',
                  nextStop: 'Aluva',
                  eta: '5 min',
                  distance: '1.2 km',
                  occupancy: 'Medium',
                ),
                BusCard(
                  busNumber: 'KL-01-5678',
                  route: 'Ernakulam - Thrissur',
                  nextStop: 'Edapally',
                  eta: '8 min',
                  distance: '2.5 km',
                  occupancy: 'High',
                ),
                BusCard(
                  busNumber: 'KL-07-9012',
                  route: 'Kottayam - Alappuzha',
                  nextStop: 'Tripunithura',
                  eta: '12 min',
                  distance: '3.8 km',
                  occupancy: 'Low',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
