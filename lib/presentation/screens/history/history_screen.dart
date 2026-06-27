import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:vanajeevan/core/constants/app_colors.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Scan History'),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: 5,
        itemBuilder: (context, index) {
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(8),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network('https://images.unsplash.com/photo-1542273917363-3b1817f69a56', width: 60, height: 60, fit: BoxFit.cover),
              ),
              title: const Text('Banyan Tree', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Scanned on Oct 1, 2023'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
          ).animate().fadeIn(delay: (index * 100).ms).slideX();
        },
      ),
    );
  }
}

