import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Alerts", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            Text("You have 3 new updates", style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.settings_outlined)),
          const SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            _buildFilterTabs(),
            const SizedBox(height: 32),
            const Text("NEW", style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.bold, letterSpacing: 1.2, fontSize: 12)),
            const SizedBox(height: 16),
            _buildAlertCard(
              type: "TICKET CONFIRMED",
              title: "Neon Summer Festival",
              message: "Your ticket for 'Neon Summer Festival' is ready! See you at the main stage.",
              time: "2m ago",
              icon: Icons.confirmation_num,
              action: "View Ticket",
              isNew: true,
            ),
            const SizedBox(height: 16),
            _buildAlertCard(
              type: "ORGANIZER UPDATE",
              title: "Tech Meetup NYC",
              message: "The organizer added a new workshop: 'Building with Flutter & AI'. Limited seat..",
              time: "1h ago",
              icon: Icons.campaign,
              action: "Join Workshop",
              isNew: true,
            ),
            const SizedBox(height: 16),
            _buildAlertCard(
              type: "EVENT SUGGESTION",
              title: "Based on your interests",
              message: "Street Food Safari is happening this weekend near your location. 12 friends ..",
              time: "3h ago",
              icon: Icons.favorite,
              action: null,
              isNew: true,
            ),
            const SizedBox(height: 32),
            const Text("EARLIER", style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.bold, letterSpacing: 1.2, fontSize: 12)),
            const SizedBox(height: 16),
             _buildAlertCard(
              type: "REMINDER",
              title: "Photography Workshop",
              message: "Don't forget! Your event starts in 24 hours. Check the location details.",
              time: "Yesterday",
              icon: Icons.calendar_today,
              action: "Get Directions",
              isNew: false,
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterTabs() {
    final filters = ["All", "Events", "Organizer", "Tickets"];
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final isSelected = index == 0;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : AppColors.surface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                if (isSelected) const Icon(Icons.check, color: Colors.white, size: 16),
                if (isSelected) const SizedBox(width: 4),
                Text(filters[index], style: TextStyle(color: isSelected ? Colors.white : AppColors.textSecondary, fontWeight: FontWeight.bold)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildAlertCard({
    required String type,
    required String title,
    required String message,
    required String time,
    required IconData icon,
    String? action,
    required bool isNew,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: AppColors.surface, shape: BoxShape.circle),
                child: Icon(icon, color: AppColors.primary, size: 24),
              ),
              if (isNew)
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    height: 10,
                    width: 10,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.cardBg, width: 2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(type, style: const TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                    Text(time, style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(message, style: TextStyle(color: AppColors.textSecondary, fontSize: 13, height: 1.4), maxLines: 2, overflow: TextOverflow.ellipsis),
                if (action != null) ...[
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.surface,
                      foregroundColor: AppColors.textPrimary,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      minimumSize: const Size(0, 0),
                    ),
                    child: Text(action, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
