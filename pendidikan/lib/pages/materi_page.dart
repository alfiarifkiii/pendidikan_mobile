import 'package:flutter/material.dart';

import 'package:pendidikan/data/materi_data.dart';
import 'package:pendidikan/widgets/materi_tile.dart';
import 'package:pendidikan/widgets/responsive_container.dart';

class MateriPage extends StatelessWidget {
  const MateriPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Materi Pelajaran')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Pilih Mata Pelajaran',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                'Klik salah satu mata pelajaran untuk membaca ringkasan dan video.',
                style: TextStyle(fontSize: 13.5, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 16),
              ...daftarMateri.map((m) => MateriTile(materi: m)),
            ],
          ),
        ),
      ),
    );
  }
}
