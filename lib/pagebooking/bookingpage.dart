import 'package:barber/pagebooking/tamplate.dart';
import 'package:flutter/material.dart';
import '../models/barber_models.dart'; // Mengambil cetakan data objek
// Mengambil komponen UI yang sudah jadi Class

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final _formKey = GlobalKey<FormState>();

  // Controller untuk menangkap input teks dari keyboard
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  // 1. DATA SIMULASI LAYANAN (Sesuai database penjualan_db nantinya)
  final List<BarberService> _services = [
    BarberService(id: "1", name: "Haircut Machos", price: 50000),
    BarberService(id: "2", name: "Shaving & Massage", price: 30000),
    BarberService(id: "3", name: "Machos Coloring", price: 100000),
  ];

  // 2. DATA SIMULASI KAPSTER
  final List<BarberStaff> _barbers = [
    BarberStaff(id: "0", name: "Pilih Acak (Random)"),
    BarberStaff(id: "1", name: "Bang Jago"),
    BarberStaff(id: "2", name: "Mas Ganteng"),
    BarberStaff(id: "3", name: "Cak Brewok"),
  ];

  // 3. VARIABEL STATE (Tempat menyimpan pilihan aktif pelanggan)
  BarberService? _selectedService;
  BarberStaff? _selectedBarber;
  DateTime _selectedDate = DateTime.now();
  String _selectedTime = "10:00";

  // Pilihan slot jam operasional barbershop
  final List<String> _timeSlots = ["09:00", "10:00", "11:00", "13:00", "14:00", "15:00", "16:00", "19:00", "20:00"];

  @override
  void dispose() {
    // Menghapus controller dari memori saat halaman ditutup agar tidak membebani performa web
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          "BOOKING FORM",
          style: TextStyle(color: Color(0xFFDEFF9A), fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
        backgroundColor: Colors.black,
        elevation: 0,
        // Tombol kembali manual ke halaman utama portal
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFFDEFF9A)),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SEKSI 1: DATA DIRI PELANGGAN
              const SectionTitle(title: "Data Diri Pelanggan"),
              CustomTextField(label: "Nama Lengkap", controller: _nameController, hint: "Contoh: Vicky Mohamad"),
              const SizedBox(height: 20),
              CustomTextField(
                label: "Nomor WhatsApp",
                controller: _phoneController,
                hint: "Contoh: 081234xxxxxx",
                isPhone: true,
              ),

              const SizedBox(height: 35),

              // SEKSI 2: PILIHAN LAYANAN CUKUR
              const SectionTitle(title: "Pilih Layanan Cukur"),
              ServiceDropdown(
                value: _selectedService,
                items: _services,
                // Menggunakan setState agar teks dropdown langsung berubah setelah diklik
                onChanged: (val) => setState(() => _selectedService = val),
              ),

              const SizedBox(height: 35),

              // SEKSI 3: PILIHAN KAPSTER/BARBER
              const SectionTitle(title: "Pilih Kapster Andalan"),
              BarberDropdown(
                value: _selectedBarber,
                items: _barbers,
                onChanged: (val) => setState(() => _selectedBarber = val),
              ),

              const SizedBox(height: 35),

              // SEKSI 4: PILIHAN TANGGAL & JAM
              const SectionTitle(title: "Atur Waktu Kunjungan"),
              CustomDateTimePicker(
                selectedDate: _selectedDate,
                selectedTime: _selectedTime,
                timeSlots: _timeSlots,
                onPickDate: () async {
                  // Memunculkan kalender bawaan Flutter pop-up
                  DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate,
                    firstDate: DateTime.now(), // Pelanggan tidak bisa pilih hari kemarin
                    lastDate: DateTime.now().add(const Duration(days: 30)), // Batas booking 1 bulan ke depan
                  );
                  if (picked != null) setState(() => _selectedDate = picked);
                },
                onTimeChanged: (val) => setState(() => _selectedTime = val!),
              ),

              const SizedBox(height: 60),

              // TOMBOL AKHIR UNTUK SUBMIT FORM
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFDEFF9A), // Warna hijau dominan Machos
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 5,
                  ),
                  onPressed: () {
                    executeBookingConfirmation();
                  },
                  child: const Text(
                    "KONFIRMASI BOOKING",
                    style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // Fungsi internal untuk memproses aksi klik konfirmasi sebelum diarahkan ke halaman tiket digital
  void executeBookingConfirmation() {
    // Sementara kita cetak dulu hasilnya di debug console terminal untuk memastikan state tidak kosong
    print("=== DATA BOOKING MASUK ===");
    print("Nama Pelanggan: ${_nameController.text}");
    print("No. WhatsApp  : ${_phoneController.text}");
    print("Layanan       : ${_selectedService?.name ?? 'Belum dipilih'}");
    print("Kapster       : ${_selectedBarber?.name ?? 'Belum dipilih'}");
    print("Jadwal        : ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year} pukul $_selectedTime");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: const Text("Data Terkonfirmasi! Siap membuat tiket digital..."), backgroundColor: Colors.green),
    );
  }
}
