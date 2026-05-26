import 'package:flutter/material.dart';
import '../models/barber_models.dart';
import '../pagebooking/tamplate.dart'; // Mengimpor semua class widget baru

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final List<BarberService> _services = [
    BarberService(id: "1", name: "Haircut Machos", price: 50000),
    BarberService(id: "2", name: "Shaving & Massage", price: 30000),
    BarberService(id: "3", name: "Machos Coloring", price: 100000),
  ];

  final List<BarberStaff> _barbers = [
    BarberStaff(id: "0", name: "Pilih Acak (Random)"),
    BarberStaff(id: "1", name: "Bang Jago"),
    BarberStaff(id: "2", name: "Mas Ganteng"),
    BarberStaff(id: "3", name: "Cak Brewok"),
  ];

  BarberService? _selectedService;
  BarberStaff? _selectedBarber;
  DateTime _selectedDate = DateTime.now();
  String _selectedTime = "10:00";

  final List<String> _timeSlots = ["09:00", "10:00", "11:00", "13:00", "14:00", "15:00", "16:00", "19:00", "20:00"];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    // Deteksi jika layar di bawah 768px (ukuran standar smartphone/tablet vertikal)
    final bool isMobileView = screenWidth < 768;

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            scrollDirection: isMobileView ? Axis.vertical : Axis.horizontal,
            child: SizedBox(
              // Jika di HP, susun ke bawah (Column) agar tidak memaksakan Row menyamping yang bikin sempit
              width: isMobileView ? screenWidth : 1300, // Menjaga lebar layout tetap proporsional
              height: isMobileView ? null : MediaQuery.of(context).size.height,
              child: Flex(
                direction: isMobileView ? Axis.vertical : Axis.horizontal,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ================= SISI KIRI: BANNER INFO (DIPERTAHANKAN) =================
                  Flexible(
                    flex: isMobileView ? 0 : 4,
                    child: Container(
                      padding: EdgeInsets.all(isMobileView ? 30 : 50),
                      decoration: const BoxDecoration(
                        color: Color(0xFF141414),
                        image: DecorationImage(
                          image: NetworkImage(
                            'https://images.unsplash.com/photo-1503951914875-452162b0f3f1?q=80&w=1000',
                          ),
                          fit: BoxFit.cover,
                          colorFilter: ColorFilter.mode(Colors.black87, BlendMode.darken),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
                            onPressed: () => Navigator.pop(context),
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.white10,
                              padding: const EdgeInsets.all(12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                          if (!isMobileView) const Spacer(),
                          const SizedBox(height: 30),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFDEFF9A).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              "● MACHOS BARBERSHOP",
                              style: TextStyle(color: Color(0xFFDEFF9A), fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            "Booking\nSekarang,\nTampil Keren!",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: isMobileView ? 36 : 56,
                              fontWeight: FontWeight.bold,
                              height: 1.1,
                            ),
                          ),
                          const SizedBox(height: 30),
                          const Row(
                            children: [
                              Icon(Icons.phone, color: Color(0xFFDEFF9A), size: 18),
                              SizedBox(width: 10),
                              Text("0812-3456-7890", style: TextStyle(color: Colors.white70)),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Row(
                            children: [
                              Icon(Icons.location_on, color: Color(0xFFDEFF9A), size: 18),
                              SizedBox(width: 10),
                              Text("Jl. Machos No. 1, Cirebon", style: TextStyle(color: Colors.white70)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // ================= SISI KANAN: FORM ISIAN DATA =================
                  Flexible(
                    flex: isMobileView ? 0 : 6,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: isMobileView ? 20 : 40, vertical: 50),
                      color: const Color(0xFF0D0D0D),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Form Booking",
                              style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              "Lengkapi semua bagian di bawah ini",
                              style: TextStyle(color: Colors.white38, fontSize: 14),
                            ),
                            const SizedBox(height: 40),

                            // 1. DATA DIRI
                            const SectionHeader(
                              icon: Icons.person,
                              title: "Data Diri",
                              subtitle: "Siapa yang mau tampil kece hari ini?",
                            ),
                            const SizedBox(height: 20),
                            // Mengubah isian Row nama & nomor hp menjadi Wrap agar tidak overflow ke samping di HP
                            Wrap(
                              spacing: 20,
                              runSpacing: 20,
                              children: [
                                SizedBox(
                                  width: isMobileView ? double.infinity : (constraints.maxWidth * 0.28),
                                  child: BookingInputField(
                                    label: "Nama Lengkap",
                                    controller: _nameController,
                                    hint: "Contoh: Vicky Mohamad",
                                    icon: Icons.person_outline,
                                  ),
                                ),
                                SizedBox(
                                  width: isMobileView ? double.infinity : (constraints.maxWidth * 0.28),
                                  child: BookingInputField(
                                    label: "Nomor WhatsApp",
                                    controller: _phoneController,
                                    hint: "Contoh: 081234xxxxxx",
                                    icon: Icons.phone_android,
                                    isPhone: true,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 40),

                            // 2. PILIHAN LAYANAN
                            const SectionHeader(
                              icon: Icons.auto_awesome,
                              title: "Pilih Layanan",
                              subtitle: "Tentukan treatment yang kamu mau",
                            ),
                            const SizedBox(height: 20),
                            ServiceCardSelector(
                              services: _services,
                              selectedService: _selectedService,
                              onServiceSelected: (service) => setState(() => _selectedService = service),
                            ),
                            const SizedBox(height: 40),

                            // 3. PILIHAN KAPSTER
                            const SectionHeader(
                              icon: Icons.content_cut,
                              title: "Pilih Kapster",
                              subtitle: "Siapa yang mau motong rambutmu?",
                            ),
                            const SizedBox(height: 20),
                            BarberChipSelector(
                              barbers: _barbers,
                              selectedBarber: _selectedBarber,
                              onBarberSelected: (barber) => setState(() => _selectedBarber = barber),
                            ),
                            const SizedBox(height: 40),

                            // 4. WAKTU KUNJUNGAN
                            const SectionHeader(
                              icon: Icons.calendar_month,
                              title: "Waktu Kunjungan",
                              subtitle: "Tentukan tanggal dan jam kedatangan",
                            ),
                            const SizedBox(height: 20),
                            Wrap(
                              spacing: 15,
                              runSpacing: 15,
                              children: [
                                SizedBox(
                                  width: isMobileView ? double.infinity : 200,
                                  child: OutlinedButton.icon(
                                    onPressed: () async {
                                      DateTime? picked = await showDatePicker(
                                        context: context,
                                        initialDate: _selectedDate,
                                        firstDate: DateTime.now(),
                                        lastDate: DateTime.now().add(const Duration(days: 30)),
                                      );
                                      if (picked != null) setState(() => _selectedDate = picked);
                                    },
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: const Color(0xFF1A1A1A),
                                      side: BorderSide.none,
                                      padding: const EdgeInsets.symmetric(vertical: 18),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                    ),
                                    icon: const Icon(Icons.calendar_month, color: Color(0xFFDEFF9A), size: 20),
                                    label: Text(
                                      "${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}",
                                      style: const TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: isMobileView ? double.infinity : 200,
                                  child: DropdownButtonFormField<String>(
                                    dropdownColor: const Color(0xFF1A1A1A),
                                    value: _selectedTime,
                                    items: _timeSlots
                                        .map(
                                          (t) => DropdownMenuItem(
                                            value: t,
                                            child: Text(t, style: const TextStyle(color: Colors.white)),
                                          ),
                                        )
                                        .toList(),
                                    onChanged: (val) => setState(() => _selectedTime = val!),
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: const Color(0xFF1A1A1A),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),
                                        borderSide: BorderSide.none,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 50),
                            // TOMBOL KONFIRMASI UTAMA
                            SizedBox(
                              width: double.infinity,
                              height: 55,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFDEFF9A),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                ),
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Booking Berhasil Dikonfirmasi!"),
                                      backgroundColor: Colors.green,
                                    ),
                                  );
                                },
                                child: const Text(
                                  "KONFIRMASI BOOKING",
                                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
