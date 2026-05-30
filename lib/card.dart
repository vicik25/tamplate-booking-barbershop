import 'package:flutter/material.dart';

class StaticChoiceCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final String description;
  final Widget nextPage;
  final bool isPrimary; // Menentukan apakah ini tombol utama (nyala) atau sekunder

  const StaticChoiceCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.description,
    required this.nextPage,
    this.isPrimary = false,
  });

  @override
  State<StaticChoiceCard> createState() => _StaticChoiceCardState();
}

class _StaticChoiceCardState extends State<StaticChoiceCard> {
  bool _isHovered = false; // Untuk efek saat kursor diarahkan (di laptop)

  @override
  Widget build(BuildContext context) {
    // Penentuan warna berdasarkan isPrimary
    final Color mainColor = widget.isPrimary ? const Color(0xFFDEFF9A) : Colors.white;
    final Color bgColor = widget.isPrimary ? const Color(0xFFDEFF9A).withOpacity(0.05) : Colors.white.withOpacity(0.03);
    final Color borderColor = widget.isPrimary ? const Color(0xFFDEFF9A).withOpacity(0.5) : Colors.white10;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => widget.nextPage));
        },
        borderRadius: BorderRadius.circular(24),
        splashColor: widget.isPrimary ? const Color(0xFFDEFF9A).withOpacity(0.2) : Colors.white10,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 300,
          padding: const EdgeInsets.all(35),
          decoration: BoxDecoration(
            color: _isHovered ? bgColor.withOpacity(0.1) : bgColor,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: _isHovered ? mainColor : borderColor, width: 1.5),
            boxShadow: _isHovered && widget.isPrimary
                ? [BoxShadow(color: mainColor.withOpacity(0.2), blurRadius: 20, spreadRadius: 2)]
                : [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Ikon dan Subtitle
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: mainColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(widget.icon, size: 28, color: mainColor),
                  ),
                  Text(
                    widget.subtitle,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      color: mainColor.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Judul Kartu
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 12),

              // Deskripsi
              Text(widget.description, style: const TextStyle(fontSize: 13, color: Colors.white54, height: 1.5)),
              const SizedBox(height: 25),

              // Indikator "Klik Disini"
              Row(
                children: [
                  Text(
                    "Pilih Menu",
                    style: TextStyle(color: mainColor, fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.arrow_forward_rounded, size: 16, color: mainColor),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
