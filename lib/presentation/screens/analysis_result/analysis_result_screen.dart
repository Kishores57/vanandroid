import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:vanajeevan/core/constants/app_colors.dart';

class AnalysisResultScreen extends StatelessWidget {
  const AnalysisResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Analysis Result')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: const DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1542273917363-3b1817f69a56'),
                  fit: BoxFit.cover,
                ),
              ),
            ).animate().fadeIn().scale(),
            const SizedBox(height: 24),
            _buildResultCard(
              title: 'Species Prediction',
              value: 'Banyan Tree (Ficus benghalensis)',
              icon: Icons.park,
            ),
            _buildResultCard(
              title: 'Confidence Score',
              value: '94.5%',
              icon: Icons.check_circle_outline,
            ),
            _buildResultCard(
              title: 'Estimated Age',
              value: '45 - 50 Years',
              icon: Icons.hourglass_bottom,
            ),
            _buildResultCard(
              title: 'Ecological Importance',
              value: '9.2 / 10',
              icon: Icons.eco,
              isHighlight: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard({required String title, required String value, required IconData icon, bool isHighlight = false}) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: isHighlight ? AppColors.primary : AppColors.secondary, size: 32),
        title: Text(title, style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
        subtitle: Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isHighlight ? AppColors.primary : AppColors.textPrimary)),
      ),
    ).animate().fadeIn().slideX();
  }
}


