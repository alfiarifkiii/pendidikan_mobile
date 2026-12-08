class Pelajaran {
  final String kode;
  final String nama;
  final String kategori;
  final String pengajar;
  final String durasi;
  final String? fotoPath;

  Pelajaran({
    required this.kode,
    required this.nama,
    required this.kategori,
    required this.pengajar,
    required this.durasi,
    this.fotoPath,
  });
}

// Data sementara untuk tampilan awal
final List<Pelajaran> dummyPelajaranList = [
  Pelajaran(
    kode: 'MP-001',
    nama: 'Matematika Dasar',
    kategori: 'Sains & Hitung',
    pengajar: 'Budi Santoso, S.Pd',
    durasi: '90 Menit',
  ),
  Pelajaran(
    kode: 'MP-002',
    nama: 'Bahasa Inggris',
    kategori: 'Bahasa & Sastra',
    pengajar: 'Siti Aminah, M.Pd',
    durasi: '60 Menit',
  ),
  Pelajaran(
    kode: 'MP-003',
    nama: 'Ilmu Pengetahuan Alam',
    kategori: 'Sains & Hitung',
    pengajar: 'Dr. Hendra Wijaya',
    durasi: '90 Menit',
  ),
  Pelajaran(
    kode: 'MP-004',
    nama: 'Algoritma & Logika Anak',
    kategori: 'Teknologi & Komputer',
    pengajar: 'Rina Kartika, S.Kom',
    durasi: '120 Menit',
  ),
];
