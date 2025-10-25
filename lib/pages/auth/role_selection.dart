import 'package:flutter/material.dart';
import '../home/home_page.dart';

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Image.asset('assets/roletext.jpg', height: 200),
              const SizedBox(height: 40),
              _buildRoleButton(
                context: context,
                icon: Icons.person_outline,
                label: "Pengemudi",
              ),
              const SizedBox(height: 16),
              _buildRoleButton(
                context: context,
                icon: Icons.car_repair,
                label: "Teknisi",
              ),
              const SizedBox(height: 16),
              _buildRoleButton(
                context: context,
                icon: Icons.admin_panel_settings_outlined,
                label: "Admin",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleButton({
    required BuildContext context,
    required IconData icon,
    required String label,
  }) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF2C2C4B),
        minimumSize: const Size(double.infinity, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
