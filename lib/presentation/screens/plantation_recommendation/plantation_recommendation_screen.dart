import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:vanajeevan/core/constants/app_colors.dart';

class PlantationRecommendationScreen extends StatelessWidget {
  const PlantationRecommendationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Plantation Strategy')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  Text('Replacement Required', style: TextStyle(color: Colors.white70, fontSize: 16)),
                  SizedBox(height: 8),
                  Text('5 Saplings', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('Compensation Score: 95%', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
                ],
              ),
            ).animate().scale(),
            const SizedBox(height: 24),
            const Align(alignment: Alignment.centerLeft, child: Text('Recommended Species', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary))),
            const SizedBox(height: 16),
            _buildSpeciesCard('Neem (Azadirachta indica)', 'High drought resistance, excellent air purifier.'),
            _buildSpeciesCard('Peepal (Ficus religiosa)', 'High oxygen output, deep root system.'),
            _buildSpeciesCard('Mango (Mangifera indica)', 'Provides fruit and dense canopy shade.'),
          ],
        ),
      ),
    );
  }

  Widget _buildSpeciesCard(String name, String desc) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const CircleAvatar(backgroundColor: AppColors.secondary, child: Icon(Icons.eco, color: Colors.white)),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(desc),
        trailing: Icon(Icons.add_circle_outline, color: AppColors.primary),
      ),
    ).animate().fadeIn().slideX();
  }
}


