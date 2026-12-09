import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PelajaranModel {
  String id;
  String namaPelajaran;
  String durasi;
  String? imagePath;

  PelajaranModel({
    required this.id,
    required this.namaPelajaran,
    required this.durasi,
    this.imagePath,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'namaPelajaran': namaPelajaran,
    'durasi': durasi,
    'imagePath': imagePath,
  };

  factory PelajaranModel.fromJson(Map<String, dynamic> json) => PelajaranModel(
    id: json['id'],
    namaPelajaran: json['namaPelajaran'],
    durasi: json['durasi'],
    imagePath: json['imagePath'],
  );
}

class PelajaranProvider extends ChangeNotifier {
  List<PelajaranModel> _allPelajaran = [
    PelajaranModel(
      id: '1',
      namaPelajaran: 'Matematika Dasar',
      durasi: '90 Menit',
    ),
    PelajaranModel(
      id: '2',
      namaPelajaran: 'Bahasa Indonesia',
      durasi: '60 Menit',
    ),
    PelajaranModel(
      id: '3',
      namaPelajaran: 'Ilmu Pengetahuan Alam',
      durasi: '75 Menit',
    ),
  ];

  String _searchQuery = '';
  int _selectedIndex = -1;

  List<PelajaranModel> get daftarPelajaran {
    if (_searchQuery.isEmpty) return _allPelajaran;
    return _allPelajaran
        .where(
          (item) => item.namaPelajaran.toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ),
        )
        .toList();
  }

  int get selectedIndex => _selectedIndex;

  PelajaranModel? get selectedPelajaran {
    final list = daftarPelajaran;
    if (_selectedIndex >= 0 && _selectedIndex < list.length) {
      return list[_selectedIndex];
    }
    return null;
  }

  PelajaranProvider() {
    loadFromPrefs();
  }

  Future<void> loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('kidssmart_pelajaran_list');
    if (raw != null) {
      final List decoded = jsonDecode(raw);
      _allPelajaran = decoded.map((e) => PelajaranModel.fromJson(e)).toList();
    }
    if (daftarPelajaran.isNotEmpty) {
      _selectedIndex = 0;
    }
    notifyListeners();
  }

  Future<void> _saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(_allPelajaran.map((e) => e.toJson()).toList());
    await prefs.setString('kidssmart_pelajaran_list', encoded);
  }

  // Navigasi & Seleksi List
  void selectIndex(int index) {
    final list = daftarPelajaran;
    if (list.isEmpty) {
      _selectedIndex = -1;
    } else {
      _selectedIndex = index.clamp(0, list.length - 1);
    }
    notifyListeners();
  }

  void goFirst() => selectIndex(0);

  void goLast() => selectIndex(daftarPelajaran.length - 1);

  void goPrev() {
    if (_selectedIndex > 0) {
      selectIndex(_selectedIndex - 1);
    }
  }

  void goNext() {
    if (_selectedIndex < daftarPelajaran.length - 1) {
      selectIndex(_selectedIndex + 1);
    }
  }

  void refreshReset() {
    _searchQuery = '';
    _selectedIndex = -1; // Siap input baru
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _selectedIndex = daftarPelajaran.isNotEmpty ? 0 : -1;
    notifyListeners();
  }

  // CRUD Operations
  Future<void> tambahPelajaran(
    String nama,
    String durasi,
    String? imagePath,
  ) async {
    final baru = PelajaranModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      namaPelajaran: nama,
      durasi: durasi,
      imagePath: imagePath,
    );
    _allPelajaran.add(baru);
    _searchQuery = '';
    _selectedIndex = _allPelajaran.length - 1;
    await _saveToPrefs();
    notifyListeners();
  }

  Future<void> editPelajaran(
    String nama,
    String durasi,
    String? imagePath,
  ) async {
    final current = selectedPelajaran;
    if (current == null) return;
    final realIdx = _allPelajaran.indexWhere((e) => e.id == current.id);
    if (realIdx != -1) {
      _allPelajaran[realIdx].namaPelajaran = nama;
      _allPelajaran[realIdx].durasi = durasi;
      if (imagePath != null) {
        _allPelajaran[realIdx].imagePath = imagePath;
      }
      await _saveToPrefs();
      notifyListeners();
    }
  }

  Future<void> hapusPelajaran() async {
    final current = selectedPelajaran;
    if (current == null) return;
    _allPelajaran.removeWhere((e) => e.id == current.id);
    if (daftarPelajaran.isEmpty) {
      _selectedIndex = -1;
    } else if (_selectedIndex >= daftarPelajaran.length) {
      _selectedIndex = daftarPelajaran.length - 1;
    }
    await _saveToPrefs();
    notifyListeners();
  }

  Future<void> updateSelectedImage(String path) async {
    final current = selectedPelajaran;
    if (current == null) return;
    final realIdx = _allPelajaran.indexWhere((e) => e.id == current.id);
    if (realIdx != -1) {
      _allPelajaran[realIdx].imagePath = path;
      await _saveToPrefs();
      notifyListeners();
    }
  }
}
