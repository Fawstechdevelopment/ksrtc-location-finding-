import 'package:flutter/material.dart';

class SavedRouteScreen extends StatelessWidget {
  const SavedRouteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Routes'),
      ),
      body: const Center(
        child: Text('Saved Routes Screen'),
      ),
    );
  }
}