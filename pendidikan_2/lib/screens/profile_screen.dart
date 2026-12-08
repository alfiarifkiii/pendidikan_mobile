import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          const SizedBox(height: 10),

          // Avatar Lingkaran Besar di Atas (Ikon)
          CircleAvatar(
            radius: 48,
            backgroundColor: const Color(0xFF1565C0).withOpacity(0.12),
            child: const Icon(
              Icons.school_rounded,
              size: 48,
              color: Color(0xFF1565C0),
            ),
          ),
          const SizedBox(height: 16),

          // Judul & Subjudul Aplikasi
          const Text(
            'KidsSmart',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Aplikasi Pengelolaan Data Pendidikan & Pelajaran',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 24),

          // Kartu Info 1: Kelompok
          _buildInfoCard(
            icon: Icons.groups_rounded,
            title: 'Kelompok',
            trailingText: 'Kelompok 3 Pendidikan',
          ),
          const SizedBox(height: 12),

          // Kartu Info 2: Kelas
          _buildInfoCard(
            icon: Icons.school_rounded,
            title: 'Kelas',
            trailingText: 'IF-A',
          ),
          const SizedBox(height: 12),

          // Kartu Info 3: Aplikasi
          _buildInfoCard(
            icon: Icons.apps_rounded,
            title: 'Aplikasi',
            trailingText: 'KidsSmart',
          ),
          const SizedBox(height: 16),

          const Divider(),
          const SizedBox(height: 8),

          // Kartu Accordion Anggota Kelompok (Manual)
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Theme(
              data: Theme.of(context)
                  .copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                initiallyExpanded: true,
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFF1565C0).withOpacity(0.12),
                  child: const Icon(
                    Icons.groups_rounded,
                    color: Color(0xFF1565C0),
                  ),
                ),
                title: const Text(
                  'Anggota Kelompok',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                subtitle: Text(
                  'Klik untuk melihat nama anggota',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                children: [
                  // --- ANGGOTA 1 ---
                  _buildAnggotaItem(
                    nomor: '1',
                    nama: 'Alfi Arifki',
                    npm: '5520124022',
                  ),

                  // --- ANGGOTA 2 ---
                  _buildAnggotaItem(
                    nomor: '2',
                    nama: 'Revalina',
                    npm: '5520124002',
                  ),

                  // --- ANGGOTA 3 ---
                  _buildAnggotaItem(
                    nomor: '3',
                    nama: 'Abdul Aziz',
                    npm: '5520124018',
                  ),

                  // --- ANGGOTA 4 ---
                  _buildAnggotaItem(
                    nomor: '4',
                    nama: 'Revaldi',
                    npm: '5520124004',
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),
          Text(
            'KidsSmart © 2026',
            style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
          ),
        ],
      ),
    );
  }

  // Widget Manual untuk Setiap Item Anggota Kelompok
  Widget _buildAnggotaItem({
    required String nomor,
    required String nama,
    required String npm,
  }) {
    return ListTile(
      leading: CircleAvatar(
        radius: 16,
        backgroundColor: const Color(0xFF1565C0).withOpacity(0.12),
        child: Text(
          nomor,
          style: const TextStyle(
            color: Color(0xFF1565C0),
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ),
      title: Text(
        nama,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      ),
      subtitle: Text(
        'NPM: $npm',
        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String trailingText,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF1565C0), size: 26),
          const SizedBox(width: 14),
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const Spacer(),
          Text(
            trailingText,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
