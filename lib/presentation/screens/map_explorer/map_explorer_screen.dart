import 'package:flutter/material.dart';
import 'package:vanajeevan/core/constants/app_colors.dart';

class MapExplorerScreen extends StatelessWidget {
  const MapExplorerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Map Explorer')),
      body: Stack(
        children: [
          Container(
            color: Colors.green.shade50,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.map, size: 100, color: Colors.green.shade200),
                  const SizedBox(height: 16),
                  Text('Google Maps Integration\n(Placeholder)', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, color: Colors.green.shade800, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 24,
            left: 24,
            right: 24,
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.location_on, color: AppColors.primary),
                        SizedBox(width: 8),
                        Text('Eco Hotspot Detected', style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text('Zone A is highly suitable for planting 10 Neem saplings. Soil moisture is optimal.'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

