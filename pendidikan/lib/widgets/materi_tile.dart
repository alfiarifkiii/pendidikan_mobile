import 'package:flutter/material.dart';
import '../models/materi_model.dart';
import '../pages/materi_detail_page.dart';

class MateriTile extends StatelessWidget {
  final Materi materi;

  const MateriTile({super.key, required this.materi});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => MateriDetailPage(materi: materi),
            ),
          );
        },
        leading: CircleAvatar(
          backgroundColor: materi.warna.withAlpha(38),
          child: Icon(materi.icon, color: materi.warna),
        ),
        title: Text(
          materi.judul,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(materi.deskripsi),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}