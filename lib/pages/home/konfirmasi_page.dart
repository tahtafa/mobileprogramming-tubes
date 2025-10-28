import 'package:flutter/material.dart';
import 'package:mobile_tubes/pages/home/home_page.dart';

class KonfirmasiPage extends StatelessWidget {
  final String nama, plat, merk, tipe, waktu;
  final DateTime tanggal;

  const KonfirmasiPage({
    super.key,
    required this.nama,
    required this.plat,
    required this.merk,
    required this.tipe,
    required this.tanggal,
    required this.waktu,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Konfirmasi Pemesanan'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Detail Pemesanan",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 16),
            _buildRow("Nama Pemesan", nama),
            _buildRow("Nomor Plat", plat),
            _buildRow("Merk Mobil", merk),
            _buildRow("Tipe Mobil", tipe),
            _buildRow(
              "Tanggal Servis",
              "${tanggal.day}/${tanggal.month}/${tanggal.year}",
            ),
            _buildRow("Waktu Servis", waktu),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Pemesanan Berhasil"),
                    content: const Text(
                      "Terima kasih telah melakukan pemesanan servis di Borotara Motors.",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => HomePage()),
                        ),
                        child: const Text("Kembali ke Beranda"),
                      ),
                    ],
                  ),
                );
              },
              child: const Text("Konfirmasi"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.black54)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
