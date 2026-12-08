import 'package:flutter/material.dart';

import 'package:pendidikan/data/materi_data.dart';
import 'package:pendidikan/data/soal_data.dart';
import 'package:pendidikan/widgets/responsive_container.dart';

import 'belajar_page.dart';
import 'evaluasi_page.dart';
import 'materi_detail_page.dart';
import 'materi_page.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  void _pilihMataPelajaranEvaluasi(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Row(
            children: [
              Icon(Icons.quiz, color: Colors.purple),
              SizedBox(width: 10),
              Text(
                'Pilih Mata Pelajaran',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          content: SizedBox(
            width: 420,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Pilih kategori soal evaluasi yang ingin kamu kerjakan:',
                    style: TextStyle(fontSize: 13.5, color: Colors.black54),
                  ),
                  const SizedBox(height: 14),
                  Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue.withAlpha(38),
                        child: const Icon(
                          Icons.all_inclusive,
                          color: Colors.blue,
                        ),
                      ),
                      title: const Text(
                        'Semua Pelajaran',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: const Text('Soal campuran semua mapel'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                      onTap: () {
                        Navigator.pop(dialogContext);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const EvaluasiPage(
                              mataPelajaran: 'Semua Pelajaran',
                              warna: Color(0xFF1565C0),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const Divider(height: 16),
                  ...daftarMateri.map((materi) {
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: materi.warna.withAlpha(38),
                          child: Icon(materi.icon, color: materi.warna),
                        ),
                        title: Text(
                          materi.judul,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                        onTap: () {
                          Navigator.pop(dialogContext);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EvaluasiPage(
                                mataPelajaran: materi.judul,
                                warna: materi.warna,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalSubMateri = daftarMateri.fold<int>(
      0,
      (sum, m) => sum + m.poin.length,
    );

    return SingleChildScrollView(
      child: ResponsiveContainer(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 700;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. HERO BANNER MODERN
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(isWide ? 32 : 22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF1565C0).withAlpha(60),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: isWide
                      ? Row(
                          children: [
                            Expanded(flex: 3, child: _heroLeftContent(context)),
                            const SizedBox(width: 24),
                            Expanded(
                              flex: 2,
                              child: _heroStatsBox(totalSubMateri),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _heroLeftContent(context),
                            const SizedBox(height: 20),
                            _heroStatsBox(totalSubMateri),
                          ],
                        ),
                ),

                const SizedBox(height: 30),

                // 2. MENU PENDIDIKAN (GRID 3 KOLOM DI DESKTOP)
                const Text(
                  'Menu Utama',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'Pilih aktivitas belajar yang sesuai dengan kebutuhanmu hari ini.',
                  style: TextStyle(fontSize: 13.5, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 16),
                GridView.count(
                  crossAxisCount: isWide ? 3 : 1,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: isWide ? 1.45 : 3.2,
                  children: [
                    _menuGridCard(
                      isWide: isWide,
                      icon: Icons.check_circle_outline,
                      title: 'Target Belajar',
                      description: 'Pantau progres harian & tips efektif.',
                      color: Colors.orange,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const BelajarPage()),
                      ),
                    ),
                    _menuGridCard(
                      isWide: isWide,
                      icon: Icons.menu_book_rounded,
                      title: 'Materi Pelajaran',
                      description: 'Rangkuman lengkap & video YouTube.',
                      color: Colors.green,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const MateriPage()),
                      ),
                    ),
                    _menuGridCard(
                      isWide: isWide,
                      icon: Icons.quiz_outlined,
                      title: 'Evaluasi Kuis',
                      description: 'Uji pemahaman per mapel atau campuran.',
                      color: Colors.purple,
                      onTap: () => _pilihMataPelajaranEvaluasi(context),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // 3. AKSES CEPAT MATA PELAJARAN
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Eksplorasi Mata Pelajaran',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const MateriPage()),
                      ),
                      child: const Text('Lihat Semua'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                GridView.builder(
                  itemCount: daftarMateri.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isWide ? 4 : 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: isWide ? 1.15 : 1.25,
                  ),
                  itemBuilder: (context, index) {
                    final m = daftarMateri[index];
                    return Card(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MateriDetailPage(materi: m),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                radius: 26,
                                backgroundColor: m.warna.withAlpha(35),
                                child: Icon(m.icon, color: m.warna, size: 28),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                m.judul,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${m.poin.length} Sub-Materi',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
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

  Widget _heroLeftContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(45),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'Platform Belajar Interaktif',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'Selamat Datang di EduSmart!',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Belajar lebih mudah, terarah, dan menyenangkan dengan rangkuman materi, video pembelajaran, serta latihan soal.',
          style: TextStyle(color: Colors.white, fontSize: 14, height: 1.5),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF1565C0),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MateriPage()),
              ),
              icon: const Icon(Icons.play_lesson),
              label: const Text(
                'Mulai Belajar',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => _pilihMataPelajaranEvaluasi(context),
              icon: const Icon(Icons.quiz),
              label: const Text('Latihan Kuis'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _heroStatsBox(int totalSubMateri) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(35),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withAlpha(60)),
      ),
      child: Column(
        children: [
          _statRow(Icons.book, '${daftarMateri.length} Mata Pelajaran'),
          const Divider(color: Colors.white30, height: 18),
          _statRow(Icons.video_library, '$totalSubMateri Materi & Video'),
          const Divider(color: Colors.white30, height: 18),
          _statRow(Icons.help_outline, '${daftarSoal.length} Bank Soal Kuis'),
        ],
      ),
    );
  }

  Widget _statRow(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 22),
        const SizedBox(width: 12),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _menuGridCard({
    required bool isWide,
    required IconData icon,
    required String title,
    required String description,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: isWide
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: color.withAlpha(35),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icon, color: color, size: 28),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                        height: 1.4,
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: color.withAlpha(35),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icon, color: color, size: 26),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            description,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios,
                      size: 15,
                      color: Colors.grey,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
