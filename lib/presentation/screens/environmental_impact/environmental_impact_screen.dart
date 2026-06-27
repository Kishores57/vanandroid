import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:vanajeevan/core/constants/app_colors.dart';

class EnvironmentalImpactScreen extends StatelessWidget {
  const EnvironmentalImpactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Environmental Impact')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildImpactItem(Icons.co2, 'Carbon Storage', '1,250 kg CO2',
              'Lifetime carbon sequestration'),
          _buildImpactItem(Icons.air, 'Oxygen Production', '340 kg O2/year',
              'Enough for 2 humans annually'),
          _buildImpactItem(Icons.pets, 'Biodiversity Score', '8.8/10',
              'Supports 15+ local species'),
          _buildImpactItem(Icons.thermostat, 'Urban Cooling', 'High (-2 C)',
              'Reduces local temperature'),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.red.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.warning, color: Colors.red),
                    SizedBox(width: 8),
                    Text(
                      'Removal Impact',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Removing this tree will result in an immediate loss of habitat and require planting 5 new saplings to offset the carbon deficit over 10 years.',
                  style: TextStyle(color: Colors.red.shade900),
                ),
              ],
            ),
          ).animate().fadeIn().slideY(),
        ],
      ),
    );
  }

  Widget _buildImpactItem(
      IconData icon, String title, String value, String desc) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: AppColors.secondary.withValues(alpha: 0.2),
              child: Icon(icon, color: AppColors.primary, size: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 14, color: AppColors.textSecondary)),
                  Text(value,
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary)),
                  Text(desc,
                      style:
                          const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn().slideX();
  }
}
