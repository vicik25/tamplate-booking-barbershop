import 'package:flutter/material.dart';
import 'card.dart';
import 'package:barber/models/barber_models.dart';

void main() {
  runApp(const MachosApp());
}

class MachosApp extends StatelessWidget {
  const MachosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Machos Barber Co',
      theme: ThemeData(brightness: Brightness.dark, scaffoldBackgroundColor: Colors.black),
      home: const MainPortalPage(), // Halaman awal aplikasi
    );
  }
}

// --- HALAMAN UTAMA PORTAL (Murni StatelessWidget) ---
class MainPortalPage extends StatelessWidget {
  const MainPortalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A1A1A), Colors.black],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // --- BAGIAN LOGO & NAMA BRAND ---
            // Sementara kita pakai icon barbershop besar, nanti bisa diganti widget Image.asset('assets/logo.png')
            const Icon(
              Icons.content_cut_rounded,
              size: 80,
              color: Color(0xFFDEFF9A), // Warna hijau khas Machos
            ),
            const SizedBox(height: 20),
            const Text(
              "MACHOS BARBER CO",
              style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold, letterSpacing: 6, color: Color(0xFFDEFF9A)),
            ),
            const SizedBox(height: 10),
            const Text(
              "Digital Management Portal",
              style: TextStyle(color: Colors.white54, fontSize: 16, letterSpacing: 2),
            ),
            const SizedBox(height: 80),

            // --- MENU PILIHAN (Responsif Menggunakan Wrap) ---
            Wrap(
              spacing: 30,
              runSpacing: 30,
              alignment: WrapAlignment.center,
              children: const [
                StaticChoiceCard(
                  title: "BOOKING SYSTEM",
                  icon: Icons.calendar_today_rounded,
                  description: "Pilih jadwal cukur & kapster favorit",
                  nextPage: BookingPage(), // Pindah ke halaman form booking
                ),
                StaticChoiceCard(
                  title: "ADMIN LOGIN",
                  icon: Icons.admin_panel_settings_rounded,
                  description: "Kelola antrean & data pelanggan",
                  nextPage: PlaceholderAdminPage(), // Sementara ke halaman kosong dulu
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class BookingPage extends StatelessWidget {
  const BookingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

// --- KOMPONEN KARTU MENU (StatelessWidget) ---

// --- HALAMAN SEMENTARA ADMIN (Biar gak error saat di-import) ---
class PlaceholderAdminPage extends StatelessWidget {
  const PlaceholderAdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Area")),
      body: const Center(child: Text("Halaman Admin Belum Dibuat")),
    );
  }
}
