import 'package:barber/models/barber_models.dart';
import 'package:flutter/material.dart';
// Import model yang kita buat tadi

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final _formKey = GlobalKey<FormState>();

  // Controller untuk input teks
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  // Data Simulasi (Nanti bisa diambil dari Database)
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

  // Variabel State (Untuk menampung pilihan user)
  BarberService? _selectedService;
  BarberStaff? _selectedBarber;
  DateTime _selectedDate = DateTime.now();
  String _selectedTime = "10:00";

  // List Jam yang tersedia
  final List<String> _timeSlots = ["09:00", "10:00", "11:00", "13:00", "14:00", "15:00", "16:00", "19:00", "20:00"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          "BOOKING FORM",
          style: TextStyle(color: Color(0xFFDEFF9A), fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Color(0xFFDEFF9A)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle("Data Diri"),
              _buildTextField("Nama Lengkap", _nameController, "Contoh: Vicky Mohamad"),
              const SizedBox(height: 15),
              _buildTextField("Nomor WhatsApp", _phoneController, "081234xxx", isPhone: true),

              const SizedBox(height: 30),
              _buildSectionTitle("Pilih Layanan"),
              _buildServiceDropdown(),

              const SizedBox(height: 30),
              _buildSectionTitle("Pilih Kapster"),
              _buildBarberDropdown(),

              const SizedBox(height: 30),
              _buildSectionTitle("Pilih Tanggal & Jam"),
              _buildDateTimePicker(),

              const SizedBox(height: 50),
              // TOMBOL KONFIRMASI
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFDEFF9A),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  onPressed: () {
                    // Logika validasi dan pindah ke tiket (Step Selanjutnya)
                    _showConfirmation();
                  },
                  child: const Text(
                    "KONFIRMASI BOOKING",
                    style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGET HELPER (Biar kode di build tidak kepanjangan) ---

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, String hint, {bool isPhone = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFFDEFF9A), fontSize: 14)),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: isPhone ? TextInputType.phone : TextInputType.text,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.white24),
            filled: true,
            fillColor: const Color(0xFF111111),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          ),
        ),
      ],
    );
  }

  Widget _buildServiceDropdown() {
    return DropdownButtonFormField<BarberService>(
      dropdownColor: const Color(0xFF111111),
      value: _selectedService,
      hint: const Text("Pilih Menu Cukur", style: TextStyle(color: Colors.white24)),
      items: _services.map((s) {
        return DropdownMenuItem(
          value: s,
          child: Text("${s.name} - Rp ${s.price}", style: const TextStyle(color: Colors.white)),
        );
      }).toList(),
      onChanged: (val) => setState(() => _selectedService = val), // Update UI saat dipilih
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFF111111),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildBarberDropdown() {
    return DropdownButtonFormField<BarberStaff>(
      dropdownColor: const Color(0xFF111111),
      value: _selectedBarber,
      hint: const Text("Pilih Barber", style: TextStyle(color: Colors.white24)),
      items: _barbers.map((b) {
        return DropdownMenuItem(
          value: b,
          child: Text(b.name, style: const TextStyle(color: Colors.white)),
        );
      }).toList(),
      onChanged: (val) => setState(() => _selectedBarber = val), // Update UI saat dipilih
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFF111111),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildDateTimePicker() {
    return Row(
      children: [
        // Tombol Tanggal
        Expanded(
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
            icon: const Icon(Icons.calendar_month, color: Color(0xFFDEFF9A)),
            label: Text(
              "${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}",
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(width: 10),
        // Dropdown Jam
        Expanded(
          child: DropdownButtonFormField<String>(
            dropdownColor: const Color(0xFF111111),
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
              fillColor: const Color(0xFF111111),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
      ],
    );
  }

  void _showConfirmation() {
    // Fungsi sederhana untuk cek data di console sebelum kita bikin halaman Tiket
    print("Booking Sukses: ${_nameController.text} | ${_selectedService?.name} | ${_selectedTime}");
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Booking Berhasil Dikonfirmasi!")));
  }
}
