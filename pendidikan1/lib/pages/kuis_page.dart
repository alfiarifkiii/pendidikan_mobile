import 'dart:async';

import 'package:flutter/material.dart';

import '../data/app_session.dart';
import '../models/soal_model.dart';
import '../widgets/clay_card.dart';
import '../widgets/responsive_container.dart';

class KuisPage extends StatefulWidget {
  const KuisPage({super.key});

  @override
  State<KuisPage> createState() => _KuisPageState();
}

class _KuisPageState extends State<KuisPage> {
  String? _mapelDipilih;
  Color _warnaAktif = const Color(0xFF7C5CFA);
  List<Soal> _soalAktif = [];

  int _nomor = 0;
  int _skor = 0;
  int? _jawabanDipilih;
  bool _selesai = false;

  // State khusus Timer Kuis Spesial
  bool _isKuisSpesial = false;
  int _sisaDetik = 0;
  bool _waktuHabis = false;
  Timer? _timer;

  void _hentikanTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void _mulaiTimerSpesial(int durasiDetik) {
    _hentikanTimer();
    _sisaDetik = durasiDetik;
    _waktuHabis = false;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_sisaDetik <= 1) {
        timer.cancel();
        setState(() {
          _sisaDetik = 0;
          _waktuHabis = true;
        });
        _selesaikanKuis();
      } else {
        setState(() {
          _sisaDetik--;
        });
      }
    });
  }

  String _formatWaktu(int totalDetik) {
    final menit = (totalDetik ~/ 60).toString().padLeft(2, '0');
    final detik = (totalDetik % 60).toString().padLeft(2, '0');
    return '$menit:$detik';
  }

  void _mulaiKuis(String mapel, Color warna) {
    _hentikanTimer();
    final bool isSemuaPelajaran = mapel == 'Semua Pelajaran';

    final List<Soal> sumberSoal = isSemuaPelajaran
        ? List<Soal>.from(AppSession.soalAktif)
        : AppSession.soalAktif.where((s) => s.mataPelajaran == mapel).toList();

    sumberSoal.shuffle();

    final int batasSoal = isSemuaPelajaran ? 20 : 10;
    final List<Soal> soalTerpilih = sumberSoal.take(batasSoal).toList();

    setState(() {
      _isKuisSpesial = false;
      _waktuHabis = false;
      _mapelDipilih = mapel;
      _warnaAktif = warna;
      _soalAktif = soalTerpilih;
      _nomor = 0;
      _skor = 0;
      _jawabanDipilih = null;
      _selesai = false;
    });
  }

  void _mulaiKuisSpesial() {
    final config = AppSession.kuisSpesial.value;
    if (config.daftarSoal.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Soal Kuis Spesial belum diisi oleh Admin.'),
        ),
      );
      return;
    }

    setState(() {
      _isKuisSpesial = true;
      _mapelDipilih = 'Kuis Spesial: ${config.judul}';
      _warnaAktif = Colors.orange.shade700;
      _soalAktif = List<Soal>.from(config.daftarSoal);
      _nomor = 0;
      _skor = 0;
      _jawabanDipilih = null;
      _selesai = false;
    });

    _mulaiTimerSpesial(config.durasiDetik);
  }

  void _kembaliPilihMapel() {
    _hentikanTimer();
    setState(() {
      _mapelDipilih = null;
      _selesai = false;
      _isKuisSpesial = false;
    });
  }

  void _jawab(int index) {
    if (_jawabanDipilih != null) return;
    setState(() {
      _jawabanDipilih = index;
      if (index == _soalAktif[_nomor].jawaban) _skor++;
    });
  }

  void _selesaikanKuis() {
    _hentikanTimer();
    if (_selesai) return;

    final nilaiAkhir = _soalAktif.isEmpty
        ? 0
        : (_skor / _soalAktif.length * 100).round();

    AppSession.catatHasilKuis(
      mataPelajaran: _mapelDipilih!,
      skor: nilaiAkhir,
      benar: _skor,
      totalSoal: _soalAktif.length,
    );

    setState(() {
      _selesai = true;
    });
  }

  void _lanjut() {
    if (_nomor < _soalAktif.length - 1) {
      setState(() {
        _nomor++;
        _jawabanDipilih = null;
      });
    } else {
      _selesaikanKuis();
    }
  }

  @override
  void dispose() {
    _hentikanTimer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_mapelDipilih == null) {
      return _layarPilihMapel();
    }
    if (_selesai) {
      return _layarHasilBintang();
    }
    return _layarPertanyaan();
  }

  // 1. LAYAR PILIH KATEGORI KUIS
  Widget _layarPilihMapel() {
    final daftarMapel = AppSession.materiAktif;

    return SingleChildScrollView(
      child: ResponsiveContainer(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 680;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // BANNER KUIS SPESIAL BERBATAS WAKTU DARI ADMIN
                ValueListenableBuilder<KuisSpesialConfig>(
                  valueListenable: AppSession.kuisSpesial,
                  builder: (context, config, _) {
                    return ClayCard(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFF9800), Color(0xFFFFB74D)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      padding: const EdgeInsets.all(22),
                      onTap: _mulaiKuisSpesial,
                      child: Row(
                        children: [
                          Container(
                            width: 62,
                            height: 62,
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(55),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(
                              Icons.timer_rounded,
                              color: Colors.white,
                              size: 36,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    'KUIS SPESIAL • WAKTU ${config.durasiDetik} DETIK',
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w900,
                                      color: Colors.orange.shade800,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  config.judul,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  '${config.daftarSoal.length} soal khusus dari Admin • Klik untuk mulai!',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          const CircleAvatar(
                            backgroundColor: Colors.white,
                            child: Icon(
                              Icons.play_arrow_rounded,
                              color: Colors.orange,
                              size: 28,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                const SizedBox(height: 24),
                const Text(
                  'Kuis Latihan Reguler',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF2D264B),
                  ),
                ),
                const SizedBox(height: 12),
                ClayCard(
                  onTap: () =>
                      _mulaiKuis('Semua Pelajaran', const Color(0xFF7C5CFA)),
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEDE9FE),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.all_inclusive_rounded,
                          color: Color(0xFF7C5CFA),
                          size: 30,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Semua Pelajaran (20 Soal Acak)',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                                color: Color(0xFF2D264B),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Soal campuran dari seluruh mata pelajaran',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const CircleAvatar(
                        backgroundColor: Color(0xFF7C5CFA),
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                GridView.builder(
                  itemCount: daftarMapel.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isWide ? 2 : 1,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: isWide ? 2.7 : 3.1,
                  ),
                  itemBuilder: (context, index) {
                    final m = daftarMapel[index];
                    return ClayCard(
                      onTap: () => _mulaiKuis(m.judul, m.warna),
                      child: Row(
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: m.warna.withAlpha(35),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(m.icon, color: m.warna, size: 28),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Kuis ${m.judul}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15.5,
                                    color: Color(0xFF2D264B),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '10 soal acak khusus ${m.judul}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 16,
                            color: m.warna,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // 2. LAYAR MENGERJAKAN SOAL (DENGAN TIMER UNTUK KUIS SPESIAL)
  Widget _layarPertanyaan() {
    final s = _soalAktif[_nomor];
    final bool waktuKritis = _isKuisSpesial && _sisaDetik <= 10;

    return SingleChildScrollView(
      child: ResponsiveContainer(
        maxWidth: 740,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: _kembaliPilihMapel,
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text('Batal'),
                ),
                Row(
                  children: [
                    if (_isKuisSpesial) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: waktuKritis
                              ? Colors.red
                              : Colors.orange.shade700,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.timer_rounded,
                              color: Colors.white,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _formatWaktu(_sisaDetik),
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: _warnaAktif.withAlpha(30),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        'Soal ${_nomor + 1} / ${_soalAktif.length}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: _warnaAktif,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: (_nomor + 1) / _soalAktif.length,
                minHeight: 10,
                backgroundColor: Colors.white,
                color: _warnaAktif,
              ),
            ),
            const SizedBox(height: 20),
            ClayCard(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.mataPelajaran,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.bold,
                      color: _warnaAktif,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    s.pertanyaan,
                    style: const TextStyle(
                      fontSize: 18.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF2D264B),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            for (int i = 0; i < s.pilihan.length; i++) ...[
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ClayCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  color: _jawabanDipilih == null
                      ? Colors.white
                      : i == s.jawaban
                      ? Colors.green.shade50
                      : i == _jawabanDipilih
                      ? Colors.red.shade50
                      : Colors.white,
                  onTap: () => _jawab(i),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: _warnaAktif.withAlpha(35),
                        child: Text(
                          String.fromCharCode(65 + i),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _warnaAktif,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          s.pilihan[i],
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (_jawabanDipilih != null && i == s.jawaban)
                        const Icon(Icons.check_circle, color: Colors.green),
                      if (_jawabanDipilih != null &&
                          i == _jawabanDipilih &&
                          i != s.jawaban)
                        const Icon(Icons.cancel, color: Colors.red),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 10),
            if (_jawabanDipilih != null)
              ElevatedButton(
                onPressed: _lanjut,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _warnaAktif,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: Text(
                  _nomor == _soalAktif.length - 1
                      ? 'Lihat Pencapaian!'
                      : 'Soal Berikutnya',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // 3. LAYAR HASIL & LENCANA
  Widget _layarHasilBintang() {
    final nilai = _soalAktif.isEmpty
        ? 0
        : (_skor / _soalAktif.length * 100).round();

    return SingleChildScrollView(
      child: ResponsiveContainer(
        maxWidth: 740,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClayCard(
              gradient: LinearGradient(
                colors: _waktuHabis
                    ? [Colors.red.shade100, Colors.orange.shade100]
                    : [const Color(0xFFEDE9FE), const Color(0xFFD8B4FE)],
              ),
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _waktuHabis
                              ? 'Waktu Habis! ⏰\nTetap Semangat, ${AppSession.namaUser}!'
                              : 'Kerja Bagus, ${AppSession.namaUser}!\nKamu Bintangnya! ⭐',
                          style: const TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF2D264B),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Hasil $_mapelDipilih sudah tercatat di riwayat nilai.',
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: Color(0xFF4C1D95),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 82,
                    height: 82,
                    decoration: BoxDecoration(
                      color: _waktuHabis ? Colors.redAccent : Colors.amber,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Icon(
                      _waktuHabis
                          ? Icons.timer_off_rounded
                          : Icons.emoji_events_rounded,
                      color: Colors.white,
                      size: 48,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Progres Kamu',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: Color(0xFF2D264B),
              ),
            ),
            const SizedBox(height: 10),
            ClayCard(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _statKolom(
                    'Skor Akhir',
                    '$nilai',
                    Icons.auto_stories,
                    const Color(0xFF7C5CFA),
                  ),
                  _statKolom(
                    'Jawaban Benar',
                    '$_skor/${_soalAktif.length}',
                    Icons.local_fire_department_rounded,
                    Colors.orange,
                  ),
                  _statKolom(
                    'Lencana',
                    '5',
                    Icons.military_tech_rounded,
                    Colors.amber.shade700,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _kembaliPilihMapel,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    icon: const Icon(Icons.grid_view_rounded),
                    label: const Text('Kembali ke Daftar Kuis'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      if (_isKuisSpesial) {
                        _mulaiKuisSpesial();
                      } else {
                        _mulaiKuis(_mapelDipilih!, _warnaAktif);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7C5CFA),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text(
                      'Ulangi Kuis',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _statKolom(String label, String nilai, IconData icon, Color warna) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Text(
              nilai,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: Color(0xFF2D264B),
              ),
            ),
            const SizedBox(width: 6),
            Icon(icon, color: warna, size: 22),
          ],
        ),
      ],
    );
  }
}
