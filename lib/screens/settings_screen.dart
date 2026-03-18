import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
        title: const Text("Settings", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildUserCard(),
            const SizedBox(height: 32),
            _buildSectionHeader("Account"),
            _buildSettingsItem(Icons.person_outline, "Personal Information", "Name, Email, Phone"),
            _buildSettingsItem(Icons.lock_reset, "Reset Password", "Change your security credentials"),
            _buildSettingsItem(Icons.notifications_none, "Notifications", "Manage alerts and updates"),
            const SizedBox(height: 32),
            _buildSectionHeader("Preferences"),
            _buildSettingsItem(Icons.language, "Language", "English (US)"),
            _buildSettingsItem(Icons.payment, "Payment Methods", "Visa •••• 4242"),
            _buildSettingsItem(Icons.dark_mode_outlined, "Appearance", "System Default"),
            const SizedBox(height: 32),
            _buildSectionHeader("More"),
            _buildSettingsItem(Icons.help_outline, "Help Center", ""),
            const SizedBox(height: 24),
            _buildSignOutBtn(),
          ],
        ),
      ),
    );
  }

  Widget _buildUserCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColors.cardBg, borderRadius: BorderRadius.circular(25)),
      child: Row(
        children: [
          const CircleAvatar(radius: 35, backgroundColor: AppColors.primary, child: Text("JD", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white))),
          const SizedBox(width: 16),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("John Doe", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text("john.doe@example.com", style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), shape: BoxShape.circle),
            child: const Icon(Icons.edit, color: AppColors.primary, size: 18),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
    );
  }

  Widget _buildSettingsItem(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        subtitle: subtitle.isNotEmpty ? Text(subtitle, style: TextStyle(color: AppColors.textSecondary, fontSize: 12)) : null,
        trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary, size: 20),
      ),
    );
  }

  Widget _buildSignOutBtn() {
    return Container(
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(10)),
          child: const Icon(Icons.logout, color: Colors.pinkAccent, size: 20),
        ),
        title: const Text("Sign Out", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.pinkAccent)),
      ),
    );
  }
}
