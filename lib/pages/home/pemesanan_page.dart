import 'package:flutter/material.dart';
import 'pilih_tanggal_page.dart';

class PemesananPage extends StatefulWidget {
  const PemesananPage({super.key});

  @override
  State<PemesananPage> createState() => _PemesananPageState();
}

class _PemesananPageState extends State<PemesananPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _platController = TextEditingController();
  final _merkController = TextEditingController();
  final _tipeController = TextEditingController();

  @override
  void dispose() {
    _namaController.dispose();
    _platController.dispose();
    _merkController.dispose();
    _tipeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Pemesanan'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(_namaController, 'Nama Pemesan'),
              _buildTextField(_platController, 'Nomor Plat'),
              _buildTextField(_merkController, 'Merk Mobil'),
              _buildTextField(_tipeController, 'Tipe Mobil'),
              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PilihTanggalPage(
                          nama: _namaController.text,
                          plat: _platController.text,
                          merk: _merkController.text,
                          tipe: _tipeController.text,
                        ),
                      ),
                    );
                  }
                },
                child: const Text("Selanjutnya"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        validator: (value) => value!.isEmpty ? '$label wajib diisi' : null,
      ),
    );
  }
}
