import 'package:flutter/material.dart';
import '../models/barber_models.dart';

// --- WIDGET JUDUL SEKSI (Stateless) ---
class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}

// --- WIDGET INPUT TEKS (Stateless) ---
class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hint;
  final bool isPhone;

  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.hint,
    this.isPhone = false,
  });

  @override
  Widget build(BuildContext context) {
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
}

// --- WIDGET DROPDOWN LAYANAN (Stateless) ---
class ServiceDropdown extends StatelessWidget {
  final BarberService? value;
  final List<BarberService> items;
  final ValueChanged<BarberService?> onChanged;

  const ServiceDropdown({super.key, required this.value, required this.items, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<BarberService>(
      dropdownColor: const Color(0xFF111111),
      value: value,
      hint: const Text("Pilih Menu Cukur", style: TextStyle(color: Colors.white24)),
      items: items.map((s) {
        return DropdownMenuItem(
          value: s,
          child: Text("${s.name} - Rp ${s.price}", style: const TextStyle(color: Colors.white)),
        );
      }).toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFF111111),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
    );
  }
}

// --- WIDGET DROPDOWN BARBER (Stateless) ---
class BarberDropdown extends StatelessWidget {
  final BarberStaff? value;
  final List<BarberStaff> items;
  final ValueChanged<BarberStaff?> onChanged;

  const BarberDropdown({super.key, required this.value, required this.items, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<BarberStaff>(
      dropdownColor: const Color(0xFF111111),
      value: value,
      hint: const Text("Pilih Barber", style: TextStyle(color: Colors.white24)),
      items: items.map((b) {
        return DropdownMenuItem(
          value: b,
          child: Text(b.name, style: const TextStyle(color: Colors.white)),
        );
      }).toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFF111111),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
    );
  }
}

// --- WIDGET PILIHAN TANGGAL & JAM (Stateless) ---
class CustomDateTimePicker extends StatelessWidget {
  final DateTime selectedDate;
  final String selectedTime;
  final List<String> timeSlots;
  final VoidCallback onPickDate;
  final ValueChanged<String?> onTimeChanged;

  const CustomDateTimePicker({
    super.key,
    required this.selectedDate,
    required this.selectedTime,
    required this.timeSlots,
    required this.onPickDate,
    required this.onTimeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onPickDate,
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.white10, width: 2),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            icon: const Icon(Icons.calendar_month, color: Color(0xFFDEFF9A)),
            label: Text(
              "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: DropdownButtonFormField<String>(
            dropdownColor: const Color(0xFF111111),
            value: selectedTime,
            items: timeSlots.map((t) {
              return DropdownMenuItem(
                value: t,
                child: Text(t, style: const TextStyle(color: Colors.white)),
              );
            }).toList(),
            onChanged: onTimeChanged,
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFF111111),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            ),
          ),
        ),
      ],
    );
  }
}
