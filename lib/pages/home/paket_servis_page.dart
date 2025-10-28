import 'package:flutter/material.dart';

class PaketServisPage extends StatelessWidget {
  final String vehicleName;
  final String vehicleImage;
  final String serviceTitle;

  const PaketServisPage({
    super.key,
    required this.vehicleName,
    required this.vehicleImage,
    required this.serviceTitle,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              "$vehicleName - ${serviceTitle.replaceAll('Servis ', '')}",
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.blue),
              onPressed: () => Navigator.pop(context),
            ),
            backgroundColor: Colors.white,
            elevation: 0,
          ),
          body: NestedScrollView(
            headerSliverBuilder: (context, _) => [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20.0),
                  child: Image.asset(
                    vehicleImage,
                    height: 150,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: _TabBarDelegate(
                  TabBar(
                    tabs: [
                      Tab(text: "Paket Servis Kecil"),
                      Tab(text: "Paket Servis Besar"),
                    ],
                    labelColor: Colors.black,
                    unselectedLabelColor: Colors.grey[600],
                    indicatorColor: Colors.black,
                  ),
                ),
              ),
            ],
            body: TabBarView(
              children: [
                _buildPaketServisKecil(context),
                _buildPlaceholderTab("Isi Layanan Paket Servis Besar"),
              ],
            ),
          ),
          bottomNavigationBar: _buildBottomBar(context),
        ),
      ),
    );
  }

  Widget _buildPlaceholderTab(String text) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [Text(text, style: const TextStyle(fontSize: 16))],
    );
  }

  Widget _buildPaketServisKecil(BuildContext context) {
    final services = [
      "Ganti oli mesin & filter oli",
      "Cek kampas rem depan & belakang",
      "Cek tekanan dan kondisi ban",
      "Cek sistem pendingin (air radiator)",
      "Cek kondisi aki dan sistem kelistrikan",
      "Cek dan bersihkan saringan udara",
    ];

    // Menggunakan ListView.separated jauh lebih bersih dan efisien
    return ListView.separated(
      padding: EdgeInsets.all(20.0),
      itemCount: services.length + 1, // +1 untuk judul "Isi Layanan"
      itemBuilder: (context, index) {
        if (index == 0) {
          // Item pertama adalah judul
          return Padding(
            padding: const EdgeInsets.only(bottom: 10.0),
            child: Text(
              "Isi Layanan",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          );
        }
        // Item selanjutnya, (index - 1) untuk akses list
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Text(
            services[index - 1],
            style: TextStyle(fontSize: 16),
          ),
        );
      },
      separatorBuilder: (context, index) {
        // Tidak ada divider setelah judul, hanya antar item
        if (index == 0) return SizedBox.shrink();
        return Divider(height: 1, color: Colors.grey[300]);
      },
    );
  }

  // Widget untuk Bottom Bar (Subtotal & Tombol Pesan)
  Widget _buildBottomBar(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20, 15, 20, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5), // Sedikit pudar
            spreadRadius: 2,
            blurRadius: 8,
            offset: Offset(0, -3), // bayangan ke atas
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Kolom Subtotal
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Subtotal",
                style: TextStyle(color: Colors.grey[700], fontSize: 14),
              ),
              SizedBox(height: 4),
              Text(
                "Rp. 1.300.000,00",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),

          // Tombol Pesan
          ElevatedButton(
            onPressed: () {
              // Aksi ketika tombol "Pesan" ditekan
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFF5B08C), // Warna oranye/peach
              foregroundColor: Colors.white, // Warna teks
              padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30), // Bentuk rounded
              ),
              elevation: 0, // Hilangkan bayangan di tombolnya
            ),
            child: Text("Pesan"),
          ),
        ],
      ),
    );
  }
}

// --- Class Delegate TabBar ---
class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  _TabBarDelegate(this.tabBar);

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: Colors.white, child: tabBar);
  }

  @override
  double get maxExtent => tabBar.preferredSize.height;
  @override
  double get minExtent => tabBar.preferredSize.height;
  @override
  bool shouldRebuild(_TabBarDelegate oldDelegate) => false;
}