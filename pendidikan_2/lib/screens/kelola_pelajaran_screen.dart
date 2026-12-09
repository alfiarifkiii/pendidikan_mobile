import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../providers/pelajaran_provider.dart';

class KelolaPelajaranScreen extends StatefulWidget {
  const KelolaPelajaranScreen({super.key});

  @override
  State<KelolaPelajaranScreen> createState() => _KelolaPelajaranScreenState();
}

class _KelolaPelajaranScreenState extends State<KelolaPelajaranScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _durasiController = TextEditingController(
    text: '90 Menit',
  );
  String? _pickedImagePath;
  int _lastSyncedIndex = -2;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _namaController.dispose();
    _durasiController.dispose();
    super.dispose();
  }

  void _syncFormWithSelected(PelajaranProvider provider) {
    if (_lastSyncedIndex != provider.selectedIndex) {
      _lastSyncedIndex = provider.selectedIndex;
      final item = provider.selectedPelajaran;
      if (item != null) {
        _namaController.text = item.namaPelajaran;
        _durasiController.text = item.durasi;
        _pickedImagePath = item.imagePath;
      } else {
        _namaController.clear();
        _durasiController.text = '90 Menit';
        _pickedImagePath = null;
      }
    }
  }

  Future<void> _pilihGambar() async {
    final picker = ImagePicker();
    final XFile? file = await picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      setState(() {
        _pickedImagePath = file.path;
      });
    }
  }

  void _showSnack(String pesan, {Color color = const Color(0xFF1976D2)}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(pesan),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showCariDialog(PelajaranProvider provider) {
    final cariCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cari Pelajaran'),
        content: TextField(
          controller: cariCtrl,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Ketik nama pelajaran...',
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              provider.setSearchQuery('');
              _lastSyncedIndex = -2;
              Navigator.pop(ctx);
            },
            child: const Text('Reset'),
          ),
          ElevatedButton(
            onPressed: () {
              provider.setSearchQuery(cariCtrl.text);
              _lastSyncedIndex = -2;
              Navigator.pop(ctx);
            },
            child: const Text('Cari'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PelajaranProvider>();
    _syncFormWithSelected(provider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('KidsSmart - Kelola Pelajaran'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0.5,
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF1976D2),
          unselectedLabelColor: Colors.grey.shade600,
          indicatorColor: const Color(0xFF1976D2),
          indicatorWeight: 3,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
          tabs: const [
            Tab(icon: Icon(Icons.edit_document), text: 'Data'),
            Tab(icon: Icon(Icons.list_alt), text: 'List Data'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildTabData(provider), _buildTabListData(provider)],
      ),
    );
  }

  // ===========================================================================
  // TAB 1: FORM DATA (DENGAN TOMBOL TAMBAH / EDIT UNTUK MENYIMPAN)
  // ===========================================================================
  Widget _buildTabData(PelajaranProvider provider) {
    final isEditMode = provider.selectedPelajaran != null;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Status Mode
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: isEditMode
                  ? const Color(0xFFE3F2FD)
                  : const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(
                  isEditMode ? Icons.edit_note : Icons.add_circle_outline,
                  size: 20,
                  color: isEditMode
                      ? const Color(0xFF1976D2)
                      : Colors.green.shade700,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    isEditMode
                        ? 'Mode Edit: ${provider.selectedPelajaran!.namaPelajaran}'
                        : 'Mode Tambah Pelajaran Baru',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isEditMode
                          ? const Color(0xFF1976D2)
                          : Colors.green.shade800,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Input Nama Pelajaran
          TextField(
            controller: _namaController,
            decoration: InputDecoration(
              labelText: 'Nama Pelajaran',
              prefixIcon: const Icon(Icons.menu_book, color: Color(0xFF1976D2)),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
          const SizedBox(height: 14),

          // Input Durasi Belajar
          TextField(
            controller: _durasiController,
            decoration: InputDecoration(
              labelText: 'Durasi Belajar',
              prefixIcon: const Icon(
                Icons.access_time,
                color: Color(0xFF1976D2),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: Colors.white,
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
          InkWell(
            onTap: _pilihGambar,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              height: 160,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: _pickedImagePath != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(13),
                      child: kIsWeb
                          ? Image.network(_pickedImagePath!, fit: BoxFit.cover)
                          : Image.file(
                              File(_pickedImagePath!),
                              fit: BoxFit.cover,
                            ),
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.add_photo_alternate_outlined,
                          size: 42,
                          color: Color(0xFF1976D2),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Ketuk untuk memilih gambar pelajaran',
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: 13.5,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 22),

          // Tombol Aksi Utama di Menu Data (Tambah atau Edit sesuai mode)
          if (!isEditMode)
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: () async {
                  if (_namaController.text.trim().isEmpty) {
                    _showSnack(
                      'Nama pelajaran tidak boleh kosong!',
                      color: Colors.red,
                    );
                    return;
                  }
                  await provider.tambahPelajaran(
                    _namaController.text.trim(),
                    _durasiController.text.trim(),
                    _pickedImagePath,
                  );
                  _lastSyncedIndex = -2;
                  _showSnack(
                    'Pelajaran baru berhasil ditambahkan!',
                    color: Colors.green,
                  );
                  _tabController.animateTo(1); // Kembali ke List Data
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade600,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.add_circle),
                label: const Text(
                  'Tambah Pelajaran',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
            )
          else
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () {
                        provider.refreshReset();
                        _lastSyncedIndex = -2;
                        _tabController.animateTo(1);
                      },
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Batal'),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    height: 48,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        if (_namaController.text.trim().isEmpty) {
                          _showSnack(
                            'Nama pelajaran tidak boleh kosong!',
                            color: Colors.red,
                          );
                          return;
                        }
                        await provider.editPelajaran(
                          _namaController.text.trim(),
                          _durasiController.text.trim(),
                          _pickedImagePath,
                        );
                        _lastSyncedIndex = -2;
                        _showSnack(
                          'Hasil edit pelajaran berhasil disimpan!',
                          color: Colors.green,
                        );
                        _tabController.animateTo(1); // Kembali ke List Data
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1976D2),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.save),
                      label: const Text(
                        'Simpan Edit',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildCoverThumbnail(String? imagePath, bool isSelected) {
    if (imagePath != null && imagePath.isNotEmpty) {
      return Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? const Color(0xFF1976D2) : Colors.grey.shade300,
            width: 1.5,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8.5),
          child: kIsWeb
              ? Image.network(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _defaultCoverIcon(isSelected),
                )
              : Image.file(
                  File(imagePath),
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _defaultCoverIcon(isSelected),
                ),
        ),
      );
    }
    return _defaultCoverIcon(isSelected);
  }

  Widget _defaultCoverIcon(bool isSelected) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF1976D2) : Colors.blue.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(
        Icons.menu_book_rounded,
        color: isSelected ? Colors.white : const Color(0xFF1976D2),
        size: 24,
      ),
    );
  }

  // ===========================================================================
  // TAB 2: LIST DATA + TOOLBAR NAVIGASI & PEMICU CRUD
  // ===========================================================================
  Widget _buildTabListData(PelajaranProvider provider) {
    final list = provider.daftarPelajaran;

    return Column(
      children: [
        Expanded(
          child: list.isEmpty
              ? const Center(
                  child: Text(
                    'Belum ada data pelajaran.\nTekan ikon Tambah di bawah untuk mengisi data.',
                    textAlign: TextAlign.center,
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final item = list[index];
                    final isSelected = index == provider.selectedIndex;

                    return Card(
                      elevation: isSelected ? 2.5 : 0.5,
                      color: isSelected
                          ? const Color(0xFFE3F2FD)
                          : Colors.white,
                      margin: const EdgeInsets.only(bottom: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: isSelected
                              ? const Color(0xFF1976D2)
                              : Colors.grey.shade300,
                          width: isSelected ? 1.8 : 1,
                        ),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        onTap: () => provider.selectIndex(index),
                        leading: _buildCoverThumbnail(
                          item.imagePath,
                          isSelected,
                        ),
                        title: Text(
                          item.namaPelajaran,
                          style: TextStyle(
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.w600,
                          ),
                        ),
                        subtitle: Text('Durasi: ${item.durasi}'),
                        trailing: Icon(
                          isSelected
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                          color: isSelected
                              ? const Color(0xFF1976D2)
                              : Colors.grey,
                        ),
                      ),
                    );
                  },
                ),
        ),

        // Toolbar 9 Ikon CRUD & Navigasi
        Container(
          margin: const EdgeInsets.fromLTRB(12, 4, 12, 12),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.07),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionIcon(Icons.first_page, 'First', () {
                  provider.goFirst();
                  _showSnack('Otomatis ke pelajaran pertama');
                }),
                _buildActionIcon(
                  Icons.chevron_left,
                  'Prev',
                  () => provider.goPrev(),
                ),
                _buildActionIcon(
                  Icons.chevron_right,
                  'Next',
                  () => provider.goNext(),
                ),
                _buildActionIcon(Icons.last_page, 'Last', () {
                  provider.goLast();
                  _showSnack('Otomatis ke pelajaran terakhir');
                }),
                _buildActionIcon(Icons.refresh, 'Refresh', () {
                  provider.refreshReset();
                  _lastSyncedIndex = -2;
                  _showSnack('Daftar dimuat ulang');
                }),
                // Ikon Tambah di List Data -> Reset form & pindah ke menu Data
                _buildActionIcon(Icons.add_circle_outline, 'Tambah', () {
                  provider.refreshReset();
                  _lastSyncedIndex = -2;
                  _tabController.animateTo(0);
                }),
                // Ikon Edit di List Data -> Pastikan ada item dipilih, lalu pindah ke menu Data
                _buildActionIcon(Icons.edit_outlined, 'Edit', () {
                  if (provider.selectedPelajaran == null) {
                    _showSnack(
                      'Pilih pelajaran di daftar terlebih dahulu!',
                      color: Colors.orange,
                    );
                    return;
                  }
                  _lastSyncedIndex = -2;
                  _tabController.animateTo(0);
                }),
                _buildActionIcon(Icons.delete_outline, 'Hapus', () async {
                  if (provider.selectedPelajaran == null) {
                    _showSnack(
                      'Pilih pelajaran yang ingin dihapus terlebih dahulu!',
                      color: Colors.orange,
                    );
                    return;
                  }
                  await provider.hapusPelajaran();
                  _lastSyncedIndex = -2;
                  _showSnack('Pelajaran berhasil dihapus', color: Colors.red);
                }),
                _buildActionIcon(
                  Icons.search,
                  'Cari',
                  () => _showCariDialog(provider),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionIcon(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: const Color(0xFF1976D2), size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
