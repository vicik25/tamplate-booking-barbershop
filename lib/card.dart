import 'package:flutter/material.dart';

class StaticChoiceCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String description;
  final Widget nextPage; // Variabel halaman tujuan

  const StaticChoiceCard({
    super.key,
    required this.title,
    required this.icon,
    required this.description,
    required this.nextPage,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Logika perpindahan halaman ketika kartu di-klik
        Navigator.push(context, MaterialPageRoute(builder: (context) => nextPage));
      },
      borderRadius: BorderRadius.circular(30),
      child: Container(
        width: 280,
        height: 320,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: const Color(0xFF111111),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white10, width: 2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 70, color: const Color(0xFFDEFF9A)),
            const SizedBox(height: 25),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 12),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.white38),
            ),
          ],
        ),
      ),
    );
  }
}
