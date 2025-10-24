import 'package:flutter/material.dart';
import 'konfirmasi_page.dart';

class PilihTanggalPage extends StatefulWidget {
  final String nama, plat, merk, tipe;

  const PilihTanggalPage({
    super.key,
    required this.nama,
    required this.plat,
    required this.merk,
    required this.tipe,
  });

  @override
  State<PilihTanggalPage> createState() => _PilihTanggalPageState();
}

class _PilihTanggalPageState extends State<PilihTanggalPage> {
  DateTime? selectedDate;
  String? selectedTime;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pilih Tanggal & Waktu'),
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
              "Pilih tanggal servis:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now().add(const Duration(days: 1)),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 30)),
                );
                if (picked != null) {
                  setState(() => selectedDate = picked);
                }
              },
              icon: const Icon(Icons.calendar_today),
              label: Text(
                selectedDate == null
                    ? "Pilih tanggal"
                    : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Pilih waktu servis:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              children: ["09:00", "11:00", "13:00", "15:00", "17:00"].map((
                time,
              ) {
                final isSelected = selectedTime == time;
                return ChoiceChip(
                  label: Text(time),
                  selected: isSelected,
                  onSelected: (_) => setState(() => selectedTime = time),
                  selectedColor: Colors.orange,
                );
              }).toList(),
            ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: selectedDate != null && selectedTime != null
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => KonfirmasiPage(
                            nama: widget.nama,
                            plat: widget.plat,
                            merk: widget.merk,
                            tipe: widget.tipe,
                            tanggal: selectedDate!,
                            waktu: selectedTime!,
                          ),
                        ),
                      );
                    }
                  : null,
              child: const Text("Lanjut ke Konfirmasi"),
            ),
          ],
        ),
      ),
    );
  }
}
