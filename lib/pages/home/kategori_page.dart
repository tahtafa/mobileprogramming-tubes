import 'package:flutter/material.dart';
import 'servis_detail_page.dart';
import 'pemesanan_page.dart';

class KategoriPage extends StatefulWidget {
  const KategoriPage({super.key});

  @override
  State<KategoriPage> createState() => _KategoriPageState();
}

class _KategoriPageState extends State<KategoriPage> {
  int selectedTab = 0; // 0 = Paket Servis, 1 = Layanan Bengkel

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Borotara Motors'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        actions: const [
          Icon(Icons.search, color: Colors.black),
          SizedBox(width: 8),
          Icon(Icons.notifications_none, color: Colors.black),
          SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          // Tabs
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _tabButton('Paket Servis', 0),
              _tabButton('Layanan Bengkel', 1),
            ],
          ),
          const Divider(),
          Expanded(
            child: selectedTab == 0
                ? _paketServisList()
                : _layananBengkelList(),
          ),
        ],
      ),
    );
  }

  Widget _tabButton(String title, int index) {
    final isActive = selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => selectedTab = index),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              color: isActive ? Colors.black : Colors.grey,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          if (isActive)
            Container(
              margin: const EdgeInsets.only(top: 4),
              height: 2,
              width: 80,
              color: Colors.orange,
            ),
        ],
      ),
    );
  }

  Widget _paketServisList() {
    final paket = [
      {'title': 'Servis Daihatsu', 'image': 'assets/servisdaihatsu.png'},
      {'title': 'Servis Toyota', 'image': 'assets/servistoyota.png'},
      {'title': 'Servis Suzuki', 'image': 'assets/servissuzuki.png'},
    ];

    return ListView.builder(
      itemCount: paket.length,
      itemBuilder: (context, index) {
        final data = paket[index];
        return ListTile(
          contentPadding: const EdgeInsets.all(16),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(data['image']!, width: 80, fit: BoxFit.cover),
          ),
          title: Text(
            data['title']!,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ServisDetailPage(title: data['title']!),
              ),
            );
          },
        );
      },
    );
  }

  Widget _layananBengkelList() {
    return ListView(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.all(16),
          leading: Image.asset('assets/booking.png', width: 80),
          title: const Text('Booking Servis Bengkel'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PemesananPage()),
            );
          },
        ),
        const ListTile(
          contentPadding: EdgeInsets.all(16),
          leading: Image(
            image: AssetImage('assets/coming_soon.png'),
            width: 80,
          ),
          title: Text('Segera Tiba!'),
        ),
      ],
    );
  }
}
