import 'package:flutter/material.dart';

import 'package:pendidikan/data/materi_data.dart';
import 'package:pendidikan/widgets/materi_tile.dart';
import 'package:pendidikan/widgets/responsive_container.dart';

class BelajarPage extends StatefulWidget {
  const BelajarPage({super.key});

  @override
  State<BelajarPage> createState() => _BelajarPageState();
}

class _BelajarPageState extends State<BelajarPage> {
  final List<String> target = [
    'Membaca satu materi pelajaran',
    'Membuat catatan ringkas',
    'Mengerjakan latihan soal',
    'Mengulang materi kemarin',
  ];

  late final List<bool> selesai = List<bool>.filled(target.length, false);

  @override
  Widget build(BuildContext context) {
    final jumlah = selesai.where((e) => e).length;
    final progress = jumlah / target.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Belajar')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Target Belajar Hari Ini',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Progres: $jumlah dari ${target.length} selesai',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 10,
                        ),
                      ),
                      if (progress == 1)
                        const Padding(
                          padding: EdgeInsets.only(top: 10),
                          child: Text(
                            'Hebat! Semua target hari ini tercapai',
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      const Divider(height: 24),
                      for (int i = 0; i < target.length; i++)
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            target[i],
                            style: TextStyle(
                              decoration: selesai[i]
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          value: selesai[i],
                          onChanged: (v) =>
                              setState(() => selesai[i] = v ?? false),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Tips Belajar Efektif',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              tipCard(
                Icons.timer,
                'Teknik Pomodoro',
                'Belajar 25 menit, istirahat 5 menit, lalu ulangi.',
              ),
              tipCard(
                Icons.edit_note,
                'Buat Catatan Sendiri',
                'Menulis ulang dengan kata-katamu membantu daya ingat.',
              ),
              tipCard(
                Icons.bedtime,
                'Tidur Cukup',
                'Otak merapikan ingatan saat tidur, jadi jangan begadang.',
              ),
              const SizedBox(height: 24),
              const Text(
                'Mulai Belajar',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...daftarMateri.map((m) => MateriTile(materi: m)),
            ],
          ),
        ),
      ),
    );
  }

  Widget tipCard(IconData icon, String judul, String isi) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.orange.withAlpha(35),
          child: Icon(icon, color: Colors.orange),
        ),
        title: Text(judul, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(isi),
      ),
    );
  }
}
