import 'package:flutter/material.dart';
import '../../widgets/bottom_nav.dart';

class RiwayatPage extends StatefulWidget {
  const RiwayatPage({super.key});

  @override
  State<RiwayatPage> createState() => _RiwayatPageState();
}

class _RiwayatPageState extends State<RiwayatPage> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final tabs = ["Semua", "Booking", "Selesai"];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Borotara Motors"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 1,
        onTap: (index) {
          // Handle navigation
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Riwayat Servis Mobil",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                tabs.length,
                (i) => ChoiceChip(
                  label: Text(tabs[i]),
                  selected: selectedTab == i,
                  onSelected: (_) => setState(() => selectedTab = i),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(child: _buildTabContent(selectedTab)),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent(int tab) {
    if (tab == 2) {
      return _serviceCard(
        "Hiace",
        "Servis Berkala 6 Bulan",
        "Jadwal Servis : 2 Jun 2025",
      );
    }
    return ListView(
      children: [
        _serviceCard(
          "Hiace",
          "Servis Berkala 6 Bulan",
          "Jadwal Servis : 2 Nov 2025",
        ),
        _serviceCard(
          "Luxio",
          "Servis Lainnya",
          "Status: FATAL • Jadwal Servis : 10 Nov 2025",
        ),
      ],
    );
  }

  Widget _serviceCard(String name, String type, String info) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(type),
            const SizedBox(height: 8),
            Text(info),
          ],
        ),
      ),
    );
  }
}
