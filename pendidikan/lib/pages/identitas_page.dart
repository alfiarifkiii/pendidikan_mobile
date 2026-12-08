import 'package:flutter/material.dart';
import 'package:pendidikan/widgets/responsive_container.dart';

class IdentitasPage extends StatelessWidget {
  const IdentitasPage({super.key});

  @override
  Widget build(BuildContext context) {
    final infoList = [
      {
        'title': 'Nama Aplikasi',
        'value': 'EduSmart',
        'icon': Icons.apps,
        'color': const Color(0xFF1565C0),
      },
      {
        'title': 'Kategori',
        'value': 'Pendidikan & E-Learning',
        'icon': Icons.category,
        'color': Colors.orange,
      },
      {
        'title': 'Versi Aplikasi',
        'value': '1.0.0 (Web & Mobile)',
        'icon': Icons.verified,
        'color': Colors.green,
      },
      {
        'title': 'Pengembang',
        'value': 'Kelompok Mahasiswa',
        'icon': Icons.code,
        'color': Colors.purple,
      },
    ];

    return SingleChildScrollView(
      child: ResponsiveContainer(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 680;

            return Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Column(
                    children: [
                      CircleAvatar(
                        radius: 46,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.school,
                          color: Color(0xFF1565C0),
                          size: 50,
                        ),
                      ),
                      SizedBox(height: 14),
                      Text(
                        'EduSmart',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Aplikasi Pendidikan Interaktif',
                        style: TextStyle(fontSize: 15, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Grid Informasi Utama
                GridView.builder(
                  itemCount: infoList.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isWide ? 2 : 1,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: isWide ? 3.2 : 3.8,
                  ),
                  itemBuilder: (context, index) {
                    final item = infoList[index];
                    final color = item['color'] as Color;
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: color.withAlpha(35),
                              child: Icon(
                                item['icon'] as IconData,
                                color: color,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    item['title'] as String,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    item['value'] as String,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 14),

                // Kartu Tujuan Aplikasi
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.teal.withAlpha(35),
                          child: const Icon(Icons.flag, color: Colors.teal),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Tujuan Pengembangan',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                'Membantu pelajar memperoleh ringkasan pengetahuan dasar, referensi video pembelajaran, serta melatih pemahaman melalui kuis interaktif secara terstruktur.',
                                style: TextStyle(fontSize: 14, height: 1.5),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
