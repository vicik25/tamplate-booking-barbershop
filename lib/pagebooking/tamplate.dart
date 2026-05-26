import 'package:flutter/material.dart';
import '../models/barber_models.dart';

// 1. CLASS JUDUL SEKSI DENGAN IKON TRANSPARAN
class SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const SectionHeader({super.key, required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: const Color(0xFFDEFF9A), size: 24),
        ),
        const SizedBox(width: 15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(subtitle, style: const TextStyle(color: Colors.white38, fontSize: 12)),
          ],
        ),
      ],
    );
  }
}

// 2. CLASS INPUT FIELD (NAMA & WHATSAPP)
class BookingInputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool isPhone;

  const BookingInputField({
    super.key,
    required this.label,
    required this.controller,
    required this.hint,
    required this.icon,
    this.isPhone = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Color(0xFFDEFF9A), fontWeight: FontWeight.w500, fontSize: 13),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: controller,
          keyboardType: isPhone ? TextInputType.phone : TextInputType.text,
          style: const TextStyle(color: Colors.white, fontSize: 14),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: Colors.white38, size: 18),
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.white24),
            filled: true,
            fillColor: const Color(0xFF1A1A1A),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
          ),
        ),
      ],
    );
  }
}

// 3. CLASS KARTU PILIHAN LAYANAN (GRID/WRAP STYLE)
class ServiceCardSelector extends StatelessWidget {
  final List<BarberService> services;
  final BarberService? selectedService;
  final ValueChanged<BarberService> onServiceSelected;

  const ServiceCardSelector({
    super.key,
    required this.services,
    required this.selectedService,
    required this.onServiceSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 15,
      runSpacing: 15,
      children: services.map((service) {
        final bool isSelected = selectedService?.id == service.id;
        return InkWell(
          onTap: () => onServiceSelected(service),
          borderRadius: BorderRadius.circular(20),
          child: Container(
            width: 200,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: isSelected ? const Color(0xFFDEFF9A) : Colors.transparent, width: 2),
              boxShadow: isSelected
                  ? [BoxShadow(color: const Color(0xFFDEFF9A).withOpacity(0.15), blurRadius: 10)]
                  : [],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.content_cut, color: isSelected ? const Color(0xFFDEFF9A) : Colors.white38, size: 24),
                const SizedBox(height: 15),
                Text(
                  service.name,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 5),
                Text(
                  "Rp ${service.price}",
                  style: const TextStyle(color: Color(0xFFDEFF9A), fontWeight: FontWeight.w600, fontSize: 14),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

// 4. CLASS PILIHAN KAPSTER CHIPS
class BarberChipSelector extends StatelessWidget {
  final List<BarberStaff> barbers;
  final BarberStaff? selectedBarber;
  final ValueChanged<BarberStaff> onBarberSelected;

  const BarberChipSelector({
    super.key,
    required this.barbers,
    required this.selectedBarber,
    required this.onBarberSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: barbers.map((barber) {
        final bool isSelected = selectedBarber?.id == barber.id;
        return ChoiceChip(
          label: Text(barber.name),
          selected: isSelected,
          onSelected: (bool selected) {
            if (selected) onBarberSelected(barber);
          },
          selectedColor: const Color(0xFFDEFF9A),
          backgroundColor: const Color(0xFF1A1A1A),
          labelStyle: TextStyle(color: isSelected ? Colors.black : Colors.white, fontWeight: FontWeight.bold),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Colors.transparent),
          ),
        );
      }).toList(),
    );
  }
}
