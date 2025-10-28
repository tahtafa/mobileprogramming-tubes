import 'package:flutter/material.dart';
import 'package:mobile_tubes/pages/home/home_page.dart';
import 'servis_detail_page.dart';
import 'pemesanan_page.dart';

class KategoriPage extends StatefulWidget {
  const KategoriPage({super.key});

  @override
  State<KategoriPage> createState() => _KategoriPageState();
}

class _KategoriPageState extends State<KategoriPage> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Borotara Motors',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => HomePage()),
            ),
          ),
        actions: [
          
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.grey, width: 0.5),
              ),
            ),
            child: Row(
              children: [
                _buildTab("Paket Servis", 0),
                _buildTab("Layanan Bengkel", 1),
              ],
            ),
          ),
          Expanded(
            child: selectedTab == 0
                ? _buildPaketServis()
                : _buildLayananBengkel(),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String title, int index) {
    bool isSelected = selectedTab == index;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected
                    ? const Color(0xFFF9A87B)
                    : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.black : Colors.grey,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPaketServis() {
    final services = [
      {'title': 'Servis Daihatsu', 'image': 'assets/servisdaihatsu.png'},
      {'title': 'Servis Toyota', 'image': 'assets/servistoyota.png'},
      {'title': 'Servis Suzuki', 'image': 'assets/servissuzuki.png'},
      {'title': 'Servis Nissan', 'image': 'assets/servisnissan.png'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: services.length,
      itemBuilder: (context, index) {
        final service = services[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    ServisDetailPage(title: service['title'] as String),
              ),
            );
          },
          child: Container(
            height: 200,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C4B),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      service['image'] as String,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLayananBengkel() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildLayananCard(
          image: 'assets/booking.png',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PemesananPage()),
            );
          },
        ),
        const SizedBox(height: 16),
        _buildLayananCard(image: 'assets/coming_soon.png', onTap: () {}),
      ],
    );
  }

  Widget _buildLayananCard({
    required String image,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          color: const Color(0xFF2C2C4B),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(image, fit: BoxFit.cover),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
