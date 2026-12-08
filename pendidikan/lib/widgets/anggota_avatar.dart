import 'package:flutter/material.dart';

class AnggotaAvatar extends StatelessWidget {
  final String path;
  final String nama;
  final double ukuran;

  const AnggotaAvatar({
    super.key,
    required this.path,
    required this.nama,
    required this.ukuran,
  });

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Image.asset(
        path,
        width: ukuran,
        height: ukuran,
        fit: BoxFit.cover,
        // Jika foto belum ada, tampilkan inisial agar aplikasi tidak error
        errorBuilder: (_, __, ___) => Container(
          width: ukuran,
          height: ukuran,
          color: Colors.blue.shade100,
          alignment: Alignment.center,
          child: Text(
            nama.isNotEmpty ? nama[0] : '?',
            style: TextStyle(
              fontSize: ukuran / 2.2,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
        ),
      ),
    );
  }
}