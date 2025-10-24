import 'package:flutter/material.dart';

class ServisDetailPage extends StatelessWidget {
  final String title;
  const ServisDetailPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> data = _getServisData(title);

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                data['image'],
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              data['description'],
              style: const TextStyle(color: Colors.black87),
            ),
            const SizedBox(height: 16),
            const Text(
              "Isi Layanan",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...data['services'].map<Widget>(
              (s) => ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text("• $s"),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "Subtotal: Rp ${data['price']}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Pesan"),
            ),
          ],
        ),
      ),
    );
  }

  Map<String, dynamic> _getServisData(String title) {
    switch (title) {
      case 'Servis Kecil':
        return {
          'image': 'assets/servis_kecil.jpg',
          'description':
              'Perawatan rutin untuk menjaga performa mesin tetap optimal.',
          'price': '700.000,00',
          'services': [
            'Ganti oli mesin & filter oli',
            'Cek filter udara',
            'Isi air radiator, aki, wiper',
            'Cek ban & tekanan angin',
            'Cek rem & lampu',
          ],
        };
      case 'Servis Besar':
        return {
          'image': 'assets/servis_besar.jpg',
          'description':
              'Perawatan menyeluruh untuk memastikan kendaraan prima.',
          'price': '2.500.000,00',
          'services': [
            'Ganti oli mesin & filter oli',
            'Cek filter udara',
            'Isi air radiator, aki, wiper',
            'Cek ban & tekanan angin',
            'Cek rem & lampu',
            'Bersihkan throttle body',
          ],
        };
      case 'Servis AC Mobil':
        return {
          'image': 'assets/servis_ac.jpg',
          'description': 'Servis menjaga kenyamanan udara di dalam kabin.',
          'price': '800.000,00',
          'services': [
            'Cuci evaporator & blower',
            'Ganti filter kabin',
            'Tambah freon',
            'Cek kebocoran sistem AC',
          ],
        };
      default:
        return {'image': '', 'description': '', 'price': '', 'services': []};
    }
  }
}
