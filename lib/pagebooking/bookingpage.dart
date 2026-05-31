import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/barber_models.dart';
import '../pagebooking/tamplate.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final _formKey = GlobalKey<FormState>();

  // 1. Definisikan controller hanya untuk input teks manual
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  // 2. Fungsi untuk kirim data ke Firestore yang sudah disempurnakan
  Future<void> _kirimKeFirebase() async {
    // Validasi: Pastikan nama tidak kosong
    if (nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Nama lengkap harus diisi!"), backgroundColor: Colors.red));
      return;
    }

    try {
      // Menghubungkan ke koleksi bernama 'bookings' di Firestore
      await FirebaseFirestore.instance.collection('bookings').add({
        'nama_pelanggan': nameController.text.trim(),
        'nomor_wa': phoneController.text.trim(),
        'jenis_layanan': _selectedService?.name ?? 'Belum memilih layanan',
        'kapster': _selectedBarber?.name ?? 'Belum memilih kapster',
        'tanggal_booking': "${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}",
        'jam_booking': _selectedTime,
        'status': 'Menunggu',
        'created_at': FieldValue.serverTimestamp(), // Catat waktu data dikirim
      });

      // Jika sukses tampilkan pesan hijau
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "Booking Berhasil Dikonfirmasi!",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            backgroundColor: Colors.green,
          ),
        );
      }

      // Kosongkan form teks setelah kirim
      nameController.clear();
      phoneController.clear();

      // Opsional: Kembali ke halaman utama setelah sukses (Hapus tanda '//' di bawah ini jika ingin diaktifkan)
      // Navigator.pop(context);
    } catch (e) {
      // Jika ada error tampilkan pesan merah
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Gagal kirim: $e"), backgroundColor: Colors.red));
      }
    }
  }

  // Data Dummy untuk Layanan dan Kapster
  final List<BarberService> services = [
    BarberService(id: "1", name: "Haircut Machos", price: 50000),
    BarberService(id: "2", name: "Shaving & Massage", price: 30000),
    BarberService(id: "3", name: "Machos Coloring", price: 100000),
    BarberService(id: "4", name: "Cepak", price: 20000),
  ];

  final List<BarberStaff> barbers = [
    BarberStaff(id: "0", name: "Pilih Acak (Random)"),
    BarberStaff(id: "1", name: "Bang Jago"),
    BarberStaff(id: "2", name: "Mas Ganteng"),
    BarberStaff(id: "3", name: "Cak Brewok"),
  ];

  // Variabel penampung pilihan user
  BarberService? _selectedService;
  BarberStaff? _selectedBarber;
  DateTime _selectedDate = DateTime.now();
  String _selectedTime = "10:00";

  final List<String> _timeSlots = ["09:00", "10:00", "11:00", "13:00", "14:00", "15:00", "16:00", "19:00", "20:00"];

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // -----------------------------------------------------------------------
    // BAGIAN 1: KITA BUAT DESAIN BANNER (GAMBAR KIRI/ATAS) TERLEBIH DAHULU
    // -----------------------------------------------------------------------
    Widget bannerSection = Container(
      padding: const EdgeInsets.all(40),
      decoration: const BoxDecoration(
        color: Color(0xFF141414),
        image: DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1503951914875-452162b0f3f1?q=80&w=1000'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black87, BlendMode.darken),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tombol Kembali
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
            onPressed: () => Navigator.pop(context),
            style: IconButton.styleFrom(
              backgroundColor: Colors.white10,
              padding: const EdgeInsets.all(12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const Spacer(),
          // Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: const Color(0xFFDEFF9A).withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              "● MACHOS BARBERSHOP",
              style: TextStyle(color: Color(0xFFDEFF9A), fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
          const SizedBox(height: 20),
          // Judul Utama
          const Text(
            "Booking\nSekarang,\nTampil Keren!",
            style: TextStyle(color: Colors.white, fontSize: 46, fontWeight: FontWeight.bold, height: 1.1),
          ),
          const Spacer(),
          // Info Kontak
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
    );

    // -----------------------------------------------------------------------
    // BAGIAN 2: KITA BUAT DESAIN FORMULIR ISIAN (BAGIAN KANAN/BAWAH)
    // -----------------------------------------------------------------------
    Widget formSection = Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Form Booking",
            style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          const Text("Lengkapi semua bagian di bawah ini", style: TextStyle(color: Colors.white38, fontSize: 14)),
          const SizedBox(height: 40),

          // 1. Data Diri
          const SectionHeader(icon: Icons.person, title: "Data Diri", subtitle: "Siapa yang mau tampil kece hari ini?"),
          const SizedBox(height: 20),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [
              SizedBox(
                width: 280,
                child: BookingInputField(
                  label: "Nama Lengkap",
                  controller: nameController, // Tersambung ke variabel nameController
                  hint: "Contoh: Vicky Mohamad",
                  icon: Icons.person_outline,
                ),
              ),
              SizedBox(
                width: 280,
                child: BookingInputField(
                  label: "Nomor WhatsApp",
                  controller: phoneController, // Tersambung ke variabel phoneController
                  hint: "Contoh: 081234xxxxxx",
                  icon: Icons.phone_android,
                  isPhone: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),

          // 2. Pilih Layanan
          const SectionHeader(
            icon: Icons.auto_awesome,
            title: "Pilih Layanan",
            subtitle: "Tentukan treatment yang kamu mau",
          ),
          const SizedBox(height: 20),
          ServiceCardSelector(
            services: services,
            selectedService: _selectedService,
            onServiceSelected: (service) => setState(() => _selectedService = service),
          ),
          const SizedBox(height: 40),

          // 3. Pilih Kapster
          const SectionHeader(
            icon: Icons.content_cut,
            title: "Pilih Kapster",
            subtitle: "Siapa yang mau motong rambutmu?",
          ),
          const SizedBox(height: 20),
          BarberChipSelector(
            barbers: barbers,
            selectedBarber: _selectedBarber,
            onBarberSelected: (barber) => setState(() => _selectedBarber = barber),
          ),
          const SizedBox(height: 40),

          // 4. Waktu Kunjungan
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
                width: 220,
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
                width: 220,
                child: DropdownButtonFormField<String>(
                  dropdownColor: const Color(0xFF1A1A1A),
                  initialValue: _selectedTime,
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
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 50),

          // Tombol Konfirmasi
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 7, 249, 31),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: () {
                // HANYA PANGGIL FUNGSI INI
                _kirimKeFirebase();
              },
              child: const Text(
                "KONFIRMASI BOOKING",
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );

    // -----------------------------------------------------------------------
    // BAGIAN 3: KITA GABUNGKAN KEDUANYA DI DALAM SATU SCAFFOLD UTAMA
    // -----------------------------------------------------------------------
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // JIKA LAYAR LEBAR (LAPTOP/DESKTOP) -> Tampilkan Menyamping (Row)
          if (constraints.maxWidth > 950) {
            return Row(
              children: [
                Expanded(flex: 4, child: bannerSection),
                Expanded(
                  flex: 6,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 60),
                    child: formSection,
                  ),
                ),
              ],
            );
          }
          // JIKA LAYAR KECIL (HP/TABLET) -> Tampilkan Menurun (Column)
          else {
            return SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 500, width: double.infinity, child: bannerSection),
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40), child: formSection),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
