// screens/route_search_screen.dart
import 'package:flutter/material.dart';

class RouteSearchScreen extends StatefulWidget {
  const RouteSearchScreen({super.key});

  @override
  State<RouteSearchScreen> createState() => _RouteSearchScreenState();
}

class _RouteSearchScreenState extends State<RouteSearchScreen> {
  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Routes'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Search Inputs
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
              child: Column(
                children: [
                  TextField(
                    controller: _fromController,
                    decoration: const InputDecoration(
                      hintText: 'From',
                      prefixIcon: Icon(Icons.my_location, color: Colors.green),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    ),
                  ),
                  Divider(height: 1, color: Colors.grey[300]),
                  TextField(
                    controller: _toController,
                    decoration: const InputDecoration(
                      hintText: 'To',
                      prefixIcon: Icon(Icons.location_on, color: Colors.red),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Search Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[700],
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Search Routes',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Voice Search Option
          

            const SizedBox(height: 30),

            // Recent Searches
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Recent Searches',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView(
                children: const [
                  RecentSearchItem(
                    from: 'Kochi',
                    to: 'Trivandrum',
                    time: '2 hours ago',
                  ),
                  RecentSearchItem(
                    from: 'Ernakulam',
                    to: 'Thrissur',
                    time: '1 day ago',
                  ),
                  RecentSearchItem(
                    from: 'Kottayam',
                    to: 'Alappuzha',
                    time: '2 days ago',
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

class RecentSearchItem extends StatelessWidget {
  final String from;
  final String to;
  final String time;

  const RecentSearchItem({
    super.key,
    required this.from,
    required this.to,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const Icon(Icons.history, color: Colors.grey),
        title: Text('$from → $to'),
        subtitle: Text(time),
        trailing: IconButton(
          icon: const Icon(Icons.north_west),
          onPressed: () {},
        ),
      ),
    );
  }
}