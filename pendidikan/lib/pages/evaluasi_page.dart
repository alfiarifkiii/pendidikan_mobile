import 'package:flutter/material.dart';

import 'package:pendidikan/data/soal_data.dart';
import 'package:pendidikan/models/soal_model.dart';
import 'package:pendidikan/widgets/responsive_container.dart';

class EvaluasiPage extends StatefulWidget {
  final String mataPelajaran;
  final Color warna;

  const EvaluasiPage({
    super.key,
    required this.mataPelajaran,
    this.warna = Colors.blue,
  });

  @override
  State<EvaluasiPage> createState() => _EvaluasiPageState();
}

class _EvaluasiPageState extends State<EvaluasiPage> {
  int nomor = 0;
  int skor = 0;
  int? dipilih;
  bool selesai = false;

  late final List<Soal> soalFiltered = _siapkanSoal();

  List<Soal> _siapkanSoal() {
    if (widget.mataPelajaran == 'Semua Pelajaran') {
      final semua = List<Soal>.from(daftarSoal);
      semua.shuffle();
      return semua;
    }
    return daftarSoal
        .where((s) => s.mataPelajaran == widget.mataPelajaran)
        .toList();
  }

  void pilih(int index) {
    if (dipilih != null) return;
    setState(() {
      dipilih = index;
      if (index == soalFiltered[nomor].jawaban) skor++;
    });
  }

  void lanjut() {
    setState(() {
      if (nomor < soalFiltered.length - 1) {
        nomor++;
        dipilih = null;
      } else {
        selesai = true;
      }
    });
  }

  void ulang() {
    setState(() {
      nomor = 0;
      skor = 0;
      dipilih = null;
      selesai = false;
      if (widget.mataPelajaran == 'Semua Pelajaran') {
        soalFiltered.shuffle();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.mataPelajaran == 'Semua Pelajaran'
              ? 'Evaluasi Semua Pelajaran'
              : 'Evaluasi ${widget.mataPelajaran}',
        ),
        backgroundColor: widget.warna,
      ),
      body: soalFiltered.isEmpty
          ? const Center(
              child: Text('Belum ada soal untuk mata pelajaran ini.'),
            )
          : (selesai ? hasil() : soal()),
    );
  }

  Widget soal() {
    final s = soalFiltered[nomor];
    return SingleChildScrollView(
      child: ResponsiveContainer(
        maxWidth: 750,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Soal ${nomor + 1} dari ${soalFiltered.length}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                if (widget.mataPelajaran == 'Semua Pelajaran')
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: widget.warna.withAlpha(30),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      s.mataPelajaran,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: widget.warna,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: (nomor + 1) / soalFiltered.length,
                minHeight: 8,
                color: widget.warna,
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  s.pertanyaan,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            for (int i = 0; i < s.pilihan.length; i++) opsi(s, i),
            const SizedBox(height: 16),
            if (dipilih != null)
              ElevatedButton(
                onPressed: lanjut,
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.warna,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  nomor == soalFiltered.length - 1
                      ? 'Lihat Hasil'
                      : 'Soal Berikutnya',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget opsi(Soal s, int i) {
    Color warnaKartu = Colors.white;
    IconData? ikon;
    if (dipilih != null) {
      if (i == s.jawaban) {
        warnaKartu = Colors.green.shade50;
        ikon = Icons.check_circle;
      } else if (i == dipilih) {
        warnaKartu = Colors.red.shade50;
        ikon = Icons.cancel;
      }
    }
    return Card(
      color: warnaKartu,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: () => pilih(i),
        leading: CircleAvatar(
          radius: 15,
          backgroundColor: widget.warna.withAlpha(38),
          child: Text(
            String.fromCharCode(65 + i),
            style: TextStyle(color: widget.warna, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(s.pilihan[i]),
        trailing: ikon == null
            ? null
            : Icon(ikon, color: i == s.jawaban ? Colors.green : Colors.red),
      ),
    );
  }

  Widget hasil() {
    final nilai = (skor / soalFiltered.length * 100).round();
    final pesan = nilai >= 80
        ? 'Luar biasa! Pertahankan ya.'
        : nilai >= 60
        ? 'Bagus! Sedikit lagi belajar pasti lebih baik.'
        : 'Jangan menyerah, pelajari materinya lagi.';
    return Center(
      child: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 500,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    nilai >= 60 ? Icons.emoji_events : Icons.menu_book,
                    size: 80,
                    color: nilai >= 60 ? Colors.amber : Colors.orange,
                  ),
                  const SizedBox(height: 15),
                  Text(
                    'Hasil Evaluasi\n${widget.mataPelajaran}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '$nilai',
                    style: TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                      color: widget.warna,
                    ),
                  ),
                  Text('Benar $skor dari ${soalFiltered.length} soal'),
                  const SizedBox(height: 10),
                  Text(pesan, textAlign: TextAlign.center),
                  const SizedBox(height: 25),
                  ElevatedButton.icon(
                    onPressed: ulang,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Ulangi Evaluasi'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: widget.warna,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Kembali ke Beranda'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
