import 'package:flutter/material.dart';

import '../widgets/crud_action_bar.dart';

class DataFormTab extends StatefulWidget {
  const DataFormTab({super.key});

  @override
  State<DataFormTab> createState() => _DataFormTabState();
}

class _DataFormTabState extends State<DataFormTab> {
  final TextEditingController _namaPelajaranController = TextEditingController(
    text: 'Matematika Dasar',
  );
  final TextEditingController _pengajarController = TextEditingController(
    text: 'Budi Santoso, S.Pd',
  );
  final TextEditingController _durasiController = TextEditingController(
    text: '90 Menit',
  );

  String _selectedKategori = 'Sains & Hitung';

  final List<String> _kategoriList = [
    'Sains & Hitung',
    'Bahasa & Sastra',
    'Sosial & Sejarah',
    'Seni & Prakarya',
    'Teknologi & Komputer',
  ];

  @override
  void dispose() {
    _namaPelajaranController.dispose();
    _pengajarController.dispose();
    _durasiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Form Data Mata Pelajaran',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1565C0),
            ),
          ),
          const SizedBox(height: 16),

          // Nama Pelajaran
          TextField(
            controller: _namaPelajaranController,
            decoration: InputDecoration(
              labelText: 'Nama Pelajaran',
              prefixIcon: const Icon(
                Icons.menu_book_rounded,
                color: Color(0xFF1565C0),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Kategori Pelajaran
          DropdownButtonFormField<String>(
            value: _selectedKategori,
            decoration: InputDecoration(
              labelText: 'Kategori Pelajaran',
              prefixIcon: const Icon(
                Icons.category_rounded,
                color: Color(0xFF1565C0),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            items: _kategoriList.map((String kategori) {
              return DropdownMenuItem<String>(
                value: kategori,
                child: Text(kategori),
              );
            }).toList(),
            onChanged: (String? newValue) {
              if (newValue != null) {
                setState(() {
                  _selectedKategori = newValue;
                });
              }
            },
          ),
          const SizedBox(height: 14),

          // Nama Pengajar
          TextField(
            controller: _pengajarController,
            decoration: InputDecoration(
              labelText: 'Nama Pengajar',
              prefixIcon: const Icon(
                Icons.person_pin_rounded,
                color: Color(0xFF1565C0),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Durasi Belajar
          TextField(
            controller: _durasiController,
            decoration: InputDecoration(
              labelText: 'Durasi Belajar',
              prefixIcon: const Icon(
                Icons.schedule_rounded,
                color: Color(0xFF1565C0),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Foto / Cover Pelajaran
          const Text(
            'Foto / Cover Pelajaran',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 110,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade400),
            ),
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_photo_alternate_outlined,
                    size: 36,
                    color: Colors.blue.shade700,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Ketuk untuk memilih gambar pelajaran',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Baris Icon CRUD
          const CrudActionBar(),
        ],
      ),
    );
  }
}
