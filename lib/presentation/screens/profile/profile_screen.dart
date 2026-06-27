import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:vanajeevan/core/constants/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text('Profile & Settings')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.secondary,
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ).animate().scale(),
            const SizedBox(height: 16),
            Text('Eco Warrior', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text('eco.warrior@vanajeevan.org', style: TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 32),
            _buildSettingTile(Icons.bookmark, 'Saved Reports'),
            _buildSettingTile(Icons.language, 'Language Preferences'),
            _buildSettingTile(Icons.notifications, 'Notifications'),
            _buildSettingTile(Icons.privacy_tip, 'Privacy Policy'),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.logout),
              label: Text('Logout'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade50, foregroundColor: Colors.red, elevation: 0),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: () {},
    ).animate().fadeIn().slideX();
  }
}


