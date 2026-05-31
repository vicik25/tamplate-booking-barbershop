import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:barber/firebase_options.dart';
import 'card.dart';
import 'package:barber/pagebooking/bookingpage.dart';

// --- INITIALIZATION FIREBASE (POSISI YANG BENAR) ---
void main() async {
  // Wajib untuk memastikan Flutter siap menjalankan proses async sebelum UI dirender
  WidgetsFlutterBinding.ensureInitialized();

  // Menyalakan mesin Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MachosApp());
}

class MachosApp extends StatelessWidget {
  const MachosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Machos Barber Co',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0A0A), // Hitam pekat premium
        fontFamily: 'Helvetica Neue', // Font default yang bersih
      ),
      home: const MainPortalPage(),
    );
  }
}

class MainPortalPage extends StatelessWidget {
  const MainPortalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 768;

    return Scaffold(
      body: Stack(
        children: [
          // 1. BACKGROUND IMAGE DENGAN GRADIENT OVERLAY (Vibe Estetik Gen Z)
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1503951914875-452162b0f3f1?q=80&w=1000',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    // ignore: deprecated_member_use
                    const Color(0xFF0A0A0A).withOpacity(0.7),
                    // ignore: deprecated_member_use
                    const Color(0xFF0A0A0A).withOpacity(0.95),
                    const Color(0xFF0A0A0A),
                  ],
                ),
              ),
            ),
          ),

          // 2. KONTEN UTAMA (Scrollable agar aman di HP)
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: isMobile ? 25 : 50, vertical: 40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // LOGO & BADGE
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        // ignore: deprecated_member_use
                        color: Colors.white.withOpacity(0.03),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white10),
                      ),
                      child: const Icon(Icons.content_cut_rounded, size: 50, color: Color(0xFFDEFF9A)),
                    ),
                    const SizedBox(height: 25),

                    // BRAND NAME
                    Text(
                      "MACHOS BARBER CO.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: isMobile ? 32 : 48,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 4,
                        color: Colors.white,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 15),

                    // PROFIL SINGKAT / TAGLINE MARKETING (Gen Z Vibe)
                    Container(
                      constraints: const BoxConstraints(maxWidth: 550),
                      child: const Text(
                        "Lebih dari sekadar potong rambut. Kami menghadirkan pengalaman grooming premium dengan sentuhan modern. Temukan gaya terbaikmu bersama kapster profesional kami. \n\n#StaySharp #MachosVibe",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white70, fontSize: 15, height: 1.6, letterSpacing: 0.5),
                      ),
                    ),
                    const SizedBox(height: 60),

                    // MENU PILIHAN (Responsif)
                    const Wrap(
                      spacing: 25,
                      runSpacing: 25,
                      alignment: WrapAlignment.center,
                      children: [
                        StaticChoiceCard(
                          title: "Booking Sekarang",
                          subtitle: "CUSTOMER",
                          icon: Icons.flash_on_rounded,
                          description:
                              "Pilih layanan, tentukan kapster favorit, dan amankan slot cukurmu secara instan tanpa antre.",
                          isPrimary: true, // Kartu ini akan menyala (CTA Utama)
                          nextPage: BookingPage(),
                        ),
                        StaticChoiceCard(
                          title: "Dashboard Admin",
                          subtitle: "MANAGEMENT",
                          icon: Icons.space_dashboard_rounded,
                          description:
                              "Akses khusus staf untuk mengelola jadwal, antrean, dan rekap data pelanggan harian.",
                          isPrimary: false,
                          nextPage: PlaceholderAdminPage(),
                        ),
                      ],
                    ),

                    const SizedBox(height: 50),
                    const Text(
                      "© 2026 Machos Barber Co. All rights reserved.",
                      style: TextStyle(color: Colors.white24, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- HALAMAN SEMENTARA ADMIN ---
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
