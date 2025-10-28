import 'package:flutter/material.dart';
import 'paket_servis_page.dart';

class ServisDetailPage extends StatelessWidget {
  final String title;
  const ServisDetailPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final vehicles = [
      {
        'name': 'Daihatsu Gran Max',
        'subtitle': 'Mulai dari\nRp 1.000.000,00',
        'image': 'assets/hiace.png',
      },
      {
        'name': 'Daihatsu Luxio',
        'subtitle': 'Mulai dari\nRp 1.200.000,00',
        'image': 'assets/hiace.png',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Paket Servis ${title.replaceAll('Servis ', '')}'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: vehicles.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final v = vehicles[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PaketServisPage(
                    serviceTitle: title,
                    vehicleName: v['name'] as String,
                    vehicleImage: v['image'] as String,
                  ),
                ),
              );
            },
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // left text
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            v['name'] as String,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            v['subtitle'] as String,
                            style: const TextStyle(color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                    // right image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        v['image'] as String,
                        width: 120,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}