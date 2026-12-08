import 'package:flutter/material.dart';

class CrudActionBar extends StatelessWidget {
  final VoidCallback? onFirst;
  final VoidCallback? onPrev;
  final VoidCallback? onNext;
  final VoidCallback? onLast;
  final VoidCallback? onRefresh;
  final VoidCallback? onTambah;
  final VoidCallback? onEdit;
  final VoidCallback? onHapus;
  final VoidCallback? onCari;

  const CrudActionBar({
    super.key,
    this.onFirst,
    this.onPrev,
    this.onNext,
    this.onLast,
    this.onRefresh,
    this.onTambah,
    this.onEdit,
    this.onHapus,
    this.onCari,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildCrudButton(Icons.first_page_rounded, 'First', onFirst),
            _buildCrudButton(Icons.chevron_left_rounded, 'Prev', onPrev),
            _buildCrudButton(Icons.chevron_right_rounded, 'Next', onNext),
            _buildCrudButton(Icons.last_page_rounded, 'Last', onLast),
            _buildCrudButton(Icons.refresh_rounded, 'Refresh', onRefresh),
            _buildCrudButton(
              Icons.add_circle_outline_rounded,
              'Tambah',
              onTambah,
            ),
            _buildCrudButton(Icons.edit_outlined, 'Edit', onEdit),
            _buildCrudButton(Icons.delete_outline_rounded, 'Hapus', onHapus),
            _buildCrudButton(Icons.search_rounded, 'Cari', onCari),
          ],
        ),
      ),
    );
  }

  Widget _buildCrudButton(IconData icon, String label, VoidCallback? onTap) {
    return InkWell(
      onTap: onTap ?? () {},
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: const Color(0xFF1565C0), size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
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
