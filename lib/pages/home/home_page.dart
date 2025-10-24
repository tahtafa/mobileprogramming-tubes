import 'package:flutter/material.dart';
import '../../widgets/bottom_nav.dart';
import 'riwayat_page.dart';
import '../profile/profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  // List of pages in your bottom navigation
  final List<Widget> _pages = [
    const DashboardPage(),
    const RiwayatPage(),
    const ProfilePage(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: _pages[_currentIndex],
        bottomNavigationBar: BottomNavBar(
          currentIndex: _currentIndex,
          onTap: _onTabTapped,
        ),
      ),
    );
  }
}

// ------------------- HOME DASHBOARD PAGE -------------------
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const SizedBox(height: 20),
              const Text(
                "Halo, Selamat Datang 👋",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0E1630),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Perawatan mobilmu jadi lebih mudah bersama Borotara Motors!",
                style: TextStyle(color: Colors.black54),
              ),

              const SizedBox(height: 30),

              // Example Feature Cards
              const Text(
                "Layanan Kami",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF0E1630),
                ),
              ),
              const SizedBox(height: 12),

              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                physics: const NeverScrollableScrollPhysics(),
                children: const [
                  ServiceCard(
                    icon: Icons.build,
                    title: "Servis",
                    color: Color(0xFF0E1630),
                  ),
                  ServiceCard(
                    icon: Icons.car_repair,
                    title: "Perbaikan",
                    color: Color(0xFF2B3F6C),
                  ),
                  ServiceCard(
                    icon: Icons.local_gas_station,
                    title: "Ganti Oli",
                    color: Color(0xFF455A64),
                  ),
                  ServiceCard(
                    icon: Icons.car_rental,
                    title: "Cuci Mobil",
                    color: Color(0xFF607D8B),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Button to Riwayat
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0E1630),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const RiwayatPage()),
                    );
                  },
                  child: const Text(
                    "Lihat Riwayat Servis",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------- SERVICE CARD WIDGET -------------------
class ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const ServiceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // Use withAlpha to avoid precision-loss deprecation of withOpacity
        color: color.withAlpha((0.9 * 255).round()),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            offset: const Offset(2, 3),
            blurRadius: 4,
          ),
        ],
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 36),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
