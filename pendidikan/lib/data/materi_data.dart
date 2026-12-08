import 'package:flutter/material.dart';
import 'package:pendidikan/models/materi_model.dart';

const List<Materi> daftarMateri = [
  Materi(
    judul: 'Matematika',
    deskripsi: 'Bilangan, aljabar, dan geometri dasar.',
    icon: Icons.calculate,
    warna: Colors.orange,
    poin: [
      SubMateri(
        judulRingkas: 'Bilangan bulat mencakup bilangan positif, nol, dan bilangan negatif.',
        penjelasanLengkap: 'Bilangan bulat adalah himpunan bilangan yang terdiri dari bilangan bulat negatif (..., -3, -2, -1), nol (0), dan bilangan bulat positif (1, 2, 3, ...). Pada garis bilangan, semakin ke kanan nilainya semakin besar, dan semakin ke kiri nilainya semakin kecil.',
        contoh: 'Contoh: -5 + 8 = 3, sedangkan -4 - 6 = -10.',
        youtubeUrl: 'https://www.youtube.com/results?search_query=materi+bilangan+bulat+kelas+7',
      ),
      SubMateri(
        judulRingkas: 'Aljabar memakai huruf (variabel) untuk mewakili bilangan yang belum diketahui, misalnya 2x + 3 = 11 maka x = 4.',
        penjelasanLengkap: 'Bentuk aljabar terdiri dari variabel (huruf pengganti angka), koefisien (angka di depan variabel), dan konstanta (angka tetap). Untuk mencari nilai variabel, kelompokkan suku sejenis di satu ruas.',
        contoh: 'Contoh: 2x + 3 = 11 -> 2x = 11 - 3 -> 2x = 8 -> x = 4.',
        youtubeUrl:
            'https://www.youtube.com/results?search_query=materi+aljabar+dasar',
      ),
      SubMateri(
        judulRingkas: 'Luas persegi panjang = panjang × lebar, sedangkan keliling = 2 × (panjang + lebar).',
        penjelasanLengkap: 'Persegi panjang adalah bangun datar segi empat yang memiliki dua pasang sisi sejajar sama panjang dan empat sudut siku-siku (90°).',
        contoh: 'Jika p = 8 cm dan l = 5 cm, maka Luas = 8 × 5 = 40 cm² dan Keliling = 2 × (8 + 5) = 26 cm.',
        youtubeUrl: 'https://www.youtube.com/results?search_query=luas+dan+keliling+persegi+panjang',
      ),
      SubMateri(
        judulRingkas:
            'Luas lingkaran = π × r², dan keliling lingkaran = 2 × π × r.',
        penjelasanLengkap: 'Lingkaran memiliki jari-jari (r) yaitu jarak dari titik pusat ke tepi lingkaran, dan diameter (d = 2 × r). Nilai konstanta π (phi) adalah 22/7 atau 3,14.',
        contoh: 'Jika r = 7 cm, maka Luas = 22/7 × 7 × 7 = 154 cm².',
        youtubeUrl: 'https://www.youtube.com/results?search_query=luas+dan+keliling+lingkaran',
      ),
    ],
  ),
  Materi(
    judul: 'Bahasa Indonesia',
    deskripsi: 'Kalimat efektif, paragraf, dan teks.',
    icon: Icons.translate,
    warna: Colors.red,
    poin: [
      SubMateri(
        judulRingkas: 'Kalimat efektif adalah kalimat yang singkat, jelas, dan tidak bertele-tele.',
        penjelasanLengkap: 'Kalimat efektif memiliki struktur yang lengkap (minimal Subjek dan Predikat), hemat kata (tidak menggunakan kata bermakna ganda), serta sesuai dengan kaidah EYD.',
        contoh: 'Tidak efektif: "Para hadirin sekalian dimohon berdiri." -> Efektif: "Hadirin dimohon berdiri."',
        youtubeUrl: 'https://www.youtube.com/results?search_query=materi+kalimat+efektif+bahasa+indonesia',
      ),
      SubMateri(
        judulRingkas: 'Paragraf terdiri dari kalimat utama (gagasan pokok) dan kalimat penjelas.',
        penjelasanLengkap: 'Kalimat utama berisi ide pokok yang menjadi dasar pengembangan paragraf (bisa di awal/deduktif atau di akhir/induktif). Kalimat penjelas berfungsi menguraikan kalimat utama.',
        contoh: 'Ide pokok biasanya berupa pernyataan umum yang diikuti rincian atau contoh.',
        youtubeUrl: 'https://www.youtube.com/results?search_query=menentukan+kalimat+utama+dan+gagasan+pokok',
      ),
      SubMateri(
        judulRingkas: 'Teks narasi bercerita tentang rangkaian peristiwa, sedangkan teks deskripsi menggambarkan suatu objek.',
        penjelasanLengkap: 'Teks narasi memiliki unsur tokoh, latar, dan alur waktu (kronologis). Sementara teks deskripsi melukiskan ciri-ciri objek secara rinci sehingga pembaca seolah melihat langsung.',
        contoh: 'Cerpen termasuk teks narasi, sedangkan ulasan tempat wisata termasuk teks deskripsi.',
        youtubeUrl: 'https://www.youtube.com/results?search_query=perbedaan+teks+narasi+dan+teks+deskripsi',
      ),
      SubMateri(
        judulRingkas: 'Gunakan huruf kapital di awal kalimat dan pada nama orang, tempat, serta hari.',
        penjelasanLengkap: 'Huruf kapital wajib dipakai pada huruf pertama awal kalimat, nama diri/orang, nama geografi (kota, gunung, sungai), nama bulan/hari, serta judul karangan.',
        contoh: 'Benar: "Pada hari Senin, Budi pergi ke Kota Bandung."',
        youtubeUrl: 'https://www.youtube.com/results?search_query=penggunaan+huruf+kapital+yang+benar',
      ),
    ],
  ),
  Materi(
    judul: 'IPA',
    deskripsi: 'Dasar-dasar sains dan alam sekitar.',
    icon: Icons.science,
    warna: Colors.green,
    poin: [
      SubMateri(
        judulRingkas: 'Fotosintesis adalah proses tumbuhan membuat makanan dengan bantuan cahaya matahari.',
        penjelasanLengkap: 'Fotosintesis berlangsung di daun (kloroplas) dengan menyerap air (H₂O) dari akar dan karbon dioksida (CO₂) dari udara, lalu menghasilkan glukosa (energi) dan oksigen (O₂).',
        contoh: 'Reaksi: 6CO₂ + 6H₂O + Cahaya Matahari -> C₆H₁₂O₆ + 6O₂.',
        youtubeUrl: 'https://www.youtube.com/results?search_query=proses+fotosintesis+pada+tumbuhan',
      ),
      SubMateri(
        judulRingkas: 'Wujud zat ada tiga: padat, cair, dan gas.',
        penjelasanLengkap: 'Zat padat memiliki bentuk dan volume tetap. Zat cair volumenya tetap tetapi bentuknya mengikuti wadah. Zat gas bentuk dan volumenya berubah-ubah memenuhi ruangan.',
        contoh: 'Es batu (padat) mencair menjadi air (cair), lalu menguap menjadi uap air (gas).',
        youtubeUrl: 'https://www.youtube.com/results?search_query=wujud+zat+dan+perubahannya',
      ),
      SubMateri(
        judulRingkas: 'Gaya adalah tarikan atau dorongan yang dapat mengubah gerak benda.',
        penjelasanLengkap: 'Gaya dapat membuat benda diam menjadi bergerak, benda bergerak menjadi berhenti, mengubah kecepatan, arah gerak, maupun bentuk benda. Satuan gaya adalah Newton (N).',
        contoh: 'Gaya gesek rem sepeda membuat laju sepeda melambat hingga berhenti.',
        youtubeUrl: 'https://www.youtube.com/results?search_query=materi+gaya+dan+gerak+ipa',
      ),
      SubMateri(
        judulRingkas: 'Rantai makanan menggambarkan perpindahan energi dari produsen ke konsumen.',
        penjelasanLengkap: 'Rantai makanan dimulai dari produsen (tumbuhan hijau), konsumen tingkat I (herbivora), konsumen tingkat II (karnivora), hingga pengurai (dekomposer).',
        contoh: 'Padi -> Tikus -> Ular -> Elang -> Jamur (Pengurai).',
        youtubeUrl: 'https://www.youtube.com/results?search_query=materi+rantai+makanan+ipa',
      ),
    ],
  ),
  Materi(
    judul: 'Bahasa Inggris',
    deskripsi: 'Tenses dan kosakata sehari-hari.',
    icon: Icons.language,
    warna: Colors.purple,
    poin: [
      SubMateri(
        judulRingkas: 'Simple Present dipakai untuk kebiasaan: "She reads a book every day."',
        penjelasanLengkap: 'Simple Present Tense digunakan untuk menyatakan rutinitas, kebiasaan sehari-hari, atau fakta umum. Untuk subjek He/She/It, kata kerja ditambah akhiran -s/-es.',
        contoh: 'I go to school every morning. / He plays football on Sunday.',
        youtubeUrl: 'https://www.youtube.com/results?search_query=penjelasan+simple+present+tense',
      ),
      SubMateri(
        judulRingkas: 'Simple Past dipakai untuk kejadian lampau: "I visited my grandmother yesterday."',
        penjelasanLengkap: 'Simple Past Tense menyatakan aktivitas yang sudah selesai terjadi di masa lampau. Kalimat positif menggunakan kata kerja bentuk kedua (Verb 2).',
        contoh: 'Go -> Went ("We went to the museum last week").',
        youtubeUrl: 'https://www.youtube.com/results?search_query=penjelasan+simple+past+tense',
      ),
      SubMateri(
        judulRingkas: 'Future memakai "will": "They will come tomorrow."',
        penjelasanLengkap: 'Simple Future Tense digunakan untuk menyatakan rencana atau kejadian yang akan terjadi di masa depan menggunakan "will + Verb 1" atau "be going to".',
        contoh: 'She will study English tonight.',
        youtubeUrl: 'https://www.youtube.com/results?search_query=penjelasan+simple+future+tense',
      ),
      SubMateri(
        judulRingkas: 'Kosakata dasar: book (buku), teacher (guru), school (sekolah), learn (belajar).',
        penjelasanLengkap: 'Menguasai kosakata (vocabulary) dasar di lingkungan sekolah mempermudah penyusunan kalimat percakapan sehari-hari dalam bahasa Inggris.',
        contoh: 'Classroom (ruang kelas), student (siswa), library (perpustakaan), homework (PR).',
        youtubeUrl: 'https://www.youtube.com/results?search_query=kosakata+bahasa+inggris+sehari+hari',
      ),
    ],
  ),
];
