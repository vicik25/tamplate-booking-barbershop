import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // Fungsi untuk memetakan nama layanan ke harga
  int _getPrice(String serviceName) {
    String lower = serviceName.toLowerCase();
    if (lower.contains("coloring")) return 100000;
    if (lower.contains("haircut")) return 50000;
    if (lower.contains("shaving")) return 30000;
    if (lower.contains("cepak")) return 20000;
    return 0; // Default jika tidak ditemukan
  }

  // Fungsi untuk update status di Firebase
  Future<void> _updateStatus(String docId, String newStatus) async {
    try {
      await FirebaseFirestore.instance.collection('bookings').doc(docId).update({'status': newStatus});
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Status berhasil diubah menjadi $newStatus"), backgroundColor: Colors.green),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Gagal mengubah status: $e"), backgroundColor: Colors.red));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFF0A0A0A),
      drawer: MediaQuery.of(context).size.width < 900 ? _buildSidebar(isMobile: true) : null,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 900;
          return Row(
            children: [
              if (isDesktop) _buildSidebar(isMobile: false),
              Expanded(child: _buildMainContent(isDesktop)),
            ],
          );
        },
      ),
    );
  }

  // ==========================================
  // WIDGET: SIDEBAR
  // ==========================================
  Widget _buildSidebar({required bool isMobile}) {
    return Container(
      width: 250,
      decoration: const BoxDecoration(
        color: Color(0xFF141414),
        border: Border(right: BorderSide(color: Colors.white10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: const Color(0xFFDEFF9A), borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.content_cut, color: Colors.black, size: 20),
                ),
                const SizedBox(width: 15),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "MachosPro",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        letterSpacing: 1,
                      ),
                    ),
                    Text("Admin Area", style: TextStyle(color: Colors.white54, fontSize: 12)),
                  ],
                ),
                if (isMobile) ...[
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ],
            ),
          ),
          const Divider(color: Colors.white10, height: 1),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
              children: [
                _buildNavItem(Icons.dashboard_rounded, "Dashboard Live", isActive: true),
                _buildNavItem(Icons.history_rounded, "Riwayat Booking"),
                _buildNavItem(Icons.people_alt_rounded, "Database Pelanggan"),
                const SizedBox(height: 30),
                const Padding(
                  padding: EdgeInsets.only(left: 10, bottom: 10),
                  child: Text(
                    "AKSI",
                    style: TextStyle(
                      color: Colors.white38,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
                _buildNavItem(
                  Icons.arrow_back_rounded,
                  "Kembali ke Portal",
                  isAction: true,
                  onTap: () {
                    if (isMobile) Navigator.pop(context);
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // WIDGET: KONTEN UTAMA (DATA DRIVEN)
  // ==========================================
  Widget _buildMainContent(bool isDesktop) {
    return Column(
      children: [
        // TOPBAR
        Container(
          padding: EdgeInsets.symmetric(horizontal: isDesktop ? 30 : 20, vertical: 20),
          decoration: const BoxDecoration(
            color: Color(0xFF0A0A0A),
            border: Border(bottom: BorderSide(color: Colors.white10)),
          ),
          child: Row(
            children: [
              if (!isDesktop)
                IconButton(
                  icon: const Icon(Icons.menu, color: Colors.white),
                  onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                ),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Operasional Hari Ini",
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.circle, color: Colors.greenAccent, size: 8),
                      SizedBox(width: 6),
                      Text("Live Sync Active", style: TextStyle(color: Colors.white54, fontSize: 13)),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add, color: Colors.black, size: 18),
                label: Text(
                  isDesktop ? "Tambah Walk-in" : "Walk-in",
                  style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFDEFF9A),
                  padding: EdgeInsets.symmetric(horizontal: isDesktop ? 20 : 15, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ),

        // STREAM DATA DARI FIREBASE
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('bookings')
                .orderBy('created_at', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator(color: Color(0xFFDEFF9A)));
              }
              if (snapshot.hasError) {
                return Center(
                  child: Text('Terjadi Kesalahan: ${snapshot.error}', style: const TextStyle(color: Colors.red)),
                );
              }

              final docs = snapshot.data?.docs ?? [];

              int totalBooking = docs.length;
              int pendapatan = 0;
              int selesai = 0;

              // Hitung Statistik Live
              for (var doc in docs) {
                final data = doc.data() as Map<String, dynamic>;
                String status = data['status']?.toString().toLowerCase() ?? '';
                if (status == 'selesai') {
                  selesai++;
                  pendapatan += _getPrice(data['jenis_layanan'] ?? '');
                }
              }

              // Format Rupiah sederhana
              String formatRupiah =
                  "Rp ${pendapatan.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}";

              return SingleChildScrollView(
                padding: EdgeInsets.all(isDesktop ? 30 : 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // KARTU METRIK RESPONSIVE
                    Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      children: [
                        _buildStatCard("Total Transaksi Masuk", totalBooking.toString(), Icons.receipt_long, isDesktop),
                        _buildStatCard(
                          "Total Pendapatan",
                          formatRupiah,
                          Icons.account_balance_wallet,
                          isDesktop,
                          isHighlight: true,
                        ),
                        _buildStatCard("Selesai Dilayani", selesai.toString(), Icons.check_circle_outline, isDesktop),
                      ],
                    ),
                    const SizedBox(height: 40),

                    // TABEL DATA LIVE
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF141414),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Antrean & Booking Terbaru",
                            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 20),

                          if (docs.isEmpty)
                            const Padding(
                              padding: EdgeInsets.all(20.0),
                              child: Center(
                                child: Text("Belum ada data pelanggan.", style: TextStyle(color: Colors.white38)),
                              ),
                            )
                          else
                            ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: docs.length,
                              separatorBuilder: (context, index) => const Divider(color: Colors.white10, height: 1),
                              itemBuilder: (context, index) {
                                final doc = docs[index];
                                final data = doc.data() as Map<String, dynamic>;
                                return _buildDataRow(doc.id, data, isDesktop);
                              },
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ==========================================
  // HELPER WIDGETS
  // ==========================================

  Widget _buildNavItem(
    IconData icon,
    String title, {
    bool isActive = false,
    bool isAction = false,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF2C2C2A) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        leading: Icon(icon, color: isActive ? const Color(0xFFDEFF9A) : (isAction ? Colors.redAccent : Colors.white54)),
        title: Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.white : (isAction ? Colors.redAccent : Colors.white70),
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        onTap: onTap ?? () {},
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, bool isDesktop, {bool isHighlight = false}) {
    double width = isDesktop ? 300 : double.infinity;
    return Container(
      width: width,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: isHighlight ? const Color(0xFFDEFF9A).withOpacity(0.05) : const Color(0xFF141414),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: isHighlight ? const Color(0xFFDEFF9A).withOpacity(0.3) : Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: isHighlight ? const Color(0xFFDEFF9A) : Colors.white54, size: 22),
              const SizedBox(width: 10),
              Text(title, style: TextStyle(color: isHighlight ? Colors.white : Colors.white54, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            value,
            style: TextStyle(
              color: isHighlight ? const Color(0xFFDEFF9A) : Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataRow(String docId, Map<String, dynamic> data, bool isDesktop) {
    String nama = data['nama_pelanggan'] ?? 'Tanpa Nama';
    String layanan = data['jenis_layanan'] ?? '-';
    String kapster = data['kapster'] ?? '-';
    String tglBooking = data['tanggal_booking'] ?? ''; // Format: DD/MM/YYYY
    String jamBooking = data['jam_booking'] ?? ''; // Format: HH:MM
    String dbStatus = data['status'] ?? 'Menunggu';
    String inisial = nama.isNotEmpty ? nama.trim()[0].toUpperCase() : '?';

    String displayStatus = dbStatus;

    // LOGIKA EXPIRED (UNKNOWN)
    // Jika masih "Menunggu", kita cek apakah sudah telat 30 menit
    if (dbStatus.toLowerCase() == 'menunggu' && tglBooking.isNotEmpty && jamBooking.isNotEmpty) {
      try {
        List<String> tglParts = tglBooking.split('/');
        List<String> jamParts = jamBooking.split(':');
        if (tglParts.length == 3 && jamParts.length == 2) {
          DateTime jadwalBooking = DateTime(
            int.parse(tglParts[2]), // Tahun
            int.parse(tglParts[1]), // Bulan
            int.parse(tglParts[0]), // Tanggal
            int.parse(jamParts[0]), // Jam
            int.parse(jamParts[1]), // Menit
          );

          // Jika waktu saat ini lebih dari 30 menit setelah jadwal booking
          if (DateTime.now().difference(jadwalBooking).inMinutes > 30) {
            displayStatus = 'Unknown';
          }
        }
      } catch (e) {
        // Abaikan jika format tanggal kacau
      }
    }

    // Konfigurasi Warna Berdasarkan Display Status
    Color stBg = const Color(0xFF2C2C2A);
    Color stText = Colors.white54;

    if (displayStatus.toLowerCase() == 'menunggu') {
      stBg = const Color(0xFFEF9F27).withOpacity(0.2);
      stText = const Color(0xFFEF9F27);
    } else if (displayStatus.toLowerCase() == 'berlangsung') {
      stBg = Colors.blueAccent.withOpacity(0.2);
      stText = Colors.blueAccent;
    } else if (displayStatus.toLowerCase() == 'selesai') {
      stBg = Colors.greenAccent.withOpacity(0.2);
      stText = Colors.greenAccent;
    } else if (displayStatus.toLowerCase() == 'batal') {
      stBg = Colors.grey.withOpacity(0.2);
      stText = Colors.grey;
    } else if (displayStatus.toLowerCase() == 'unknown') {
      stBg = Colors.red.withOpacity(0.2);
      stText = Colors.redAccent;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: const Color(0xFF2C2C2A),
            child: Text(
              inisial,
              style: const TextStyle(color: Color(0xFFDEFF9A), fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nama,
                  style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text("$layanan • $kapster", style: const TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
          if (isDesktop)
            Expanded(
              flex: 1,
              child: Text(jamBooking, style: const TextStyle(color: Colors.white54, fontSize: 14)),
            ),

          // TOMBOL MENU DROPDOWN UNTUK UPDATE STATUS
          PopupMenuButton<String>(
            tooltip: "Ubah Status",
            onSelected: (String newValue) {
              _updateStatus(docId, newValue);
            },
            color: const Color(0xFF2C2C2A),
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'Menunggu',
                child: Text('⏳ Menunggu', style: TextStyle(color: Colors.white)),
              ),
              const PopupMenuItem<String>(
                value: 'Berlangsung',
                child: Text('✂️ Berlangsung', style: TextStyle(color: Colors.white)),
              ),
              const PopupMenuItem<String>(
                value: 'Selesai',
                child: Text('✅ Selesai (Beres)', style: TextStyle(color: Colors.white)),
              ),
              const PopupMenuItem<String>(
                value: 'Batal',
                child: Text('❌ Batal (Tidak Jadi)', style: TextStyle(color: Colors.white)),
              ),
            ],
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: stBg,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: stText.withOpacity(0.5)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    displayStatus,
                    style: TextStyle(color: stText, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 5),
                  Icon(Icons.arrow_drop_down, color: stText, size: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
