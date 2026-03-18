import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CreateEventScreen extends StatefulWidget {
  const CreateEventScreen({super.key});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  int _currentStep = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
        title: const Text("List Your Event", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          TextButton(onPressed: () {}, child: const Text("Draft", style: TextStyle(color: Colors.brown))),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStepHeader("Cover Media", 1),
            if (_currentStep >= 1) _buildCoverMediaSection(),
            const SizedBox(height: 32),
            _buildStepHeader("Event Basics", 2),
            if (_currentStep >= 2) _buildEventBasicsSection(),
            const SizedBox(height: 32),
            _buildStepHeader("Tickets", 3),
            if (_currentStep >= 3) _buildTicketsSection(),
            const SizedBox(height: 32),
            _buildAboutSection(),
            const SizedBox(height: 40),
            _buildPublishButton(),
            const Center(child: Text("Save as Draft", style: TextStyle(color: AppColors.textSecondary, fontSize: 13))),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildStepHeader(String title, int step) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Text("Step $step/3", style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
      ],
    );
  }

  Widget _buildCoverMediaSection() {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white10, shape: BoxShape.circle),
            child: const Icon(Icons.add_a_photo, color: AppColors.primary, size: 30),
          ),
          const SizedBox(height: 16),
          const Text("Add high-energy cover photo", style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text("Up to 10MB (JPG, PNG)", style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              setState(() => _currentStep = 2);
            },
            icon: const Icon(Icons.file_upload_outlined, size: 18),
            label: const Text("Upload"),
          ),
        ],
      ),
    );
  }

  Widget _buildEventBasicsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        _buildInputField("Event Title", "e.g. Underground Techno Night", Icons.title),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(child: _buildInputField("Date", "Oct 24, 2023", Icons.calendar_today)),
            const SizedBox(width: 16),
            Expanded(child: _buildInputField("Time", "22:00 PM", Icons.access_time)),
          ],
        ),
        const SizedBox(height: 20),
        _buildInputField("Location", "Search for a venue or address", Icons.location_on),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.network(
            'https://images.unsplash.com/photo-1524660958101-74cbdb632832?q=80&w=1000&auto=format&fit=crop',
            height: 120,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              height: 120,
              width: double.infinity,
              color: AppColors.surface,
              child: const Icon(Icons.map_outlined, color: AppColors.textSecondary, size: 30),
            ),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(onPressed: () => setState(() => _currentStep = 3), child: const Text("Next Step")),
      ],
    );
  }

  Widget _buildTicketsSection() {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColors.cardBg, borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Paid Event", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text("Set your ticket price", style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                ],
              ),
              Switch(value: true, onChanged: (v) {}, activeColor: AppColors.primary),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: _buildInputField("Price (USD)", "0.00", Icons.wallet)),
              const SizedBox(width: 16),
              Expanded(child: _buildInputField("Capacity", "Unlimited", Icons.group)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("About the Event", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          height: 150,
          decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(20)),
          child: const TextField(
            maxLines: null,
            decoration: InputDecoration(
              hintText: "Tell the world why they should come...",
              border: InputBorder.none,
              filled: false,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInputField(String label, String hint, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        const SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: AppColors.textSecondary, size: 20),
            hintText: hint,
          ),
        ),
      ],
    );
  }

  Widget _buildPublishButton() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        ),
        child: const Text("Publish Event 🚀", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
