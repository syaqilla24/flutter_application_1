import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../models/materi.dart';
import '../../../shared/widgets/status_chip.dart';
import '../../../shared/widgets/surface_card.dart';

/// Kartu satu materi pada daftar: nomor berwarna, judul, status, dan gembok
/// kalau materi belum boleh dibuka.
class MateriListItem extends StatelessWidget {
  final Materi materi;
  final int nomor;
  final Color warna;
  final bool terkunci;
  final VoidCallback onTap;

  const MateriListItem({
    super.key,
    required this.materi,
    required this.nomor,
    required this.warna,
    required this.terkunci,
    required this.onTap,
  });

  Widget _chip() {
    if (terkunci) {
      return const StatusChip(
        'Terkunci',
        icon: Icons.lock_outline,
        warna: AppColors.muted,
        latar: AppColors.line,
      );
    }
    if (materi.selesai) {
      return const StatusChip.sukses('Selesai', icon: Icons.check_circle);
    }
    if (materi.status == statusSedang) {
      return const StatusChip('Sedang Dipelajari', icon: Icons.auto_stories);
    }
    return const StatusChip(
      'Belum Dipelajari',
      icon: Icons.play_circle_outline,
      warna: AppColors.muted,
      latar: AppColors.tint,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      onTap: onTap,
      color: terkunci ? AppColors.terkunci : Colors.white,
      bayangan: !terkunci,
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: terkunci ? AppColors.line : warna,
              borderRadius: BorderRadius.circular(16),
            ),
            child: terkunci
                ? const Icon(Icons.lock_outline, color: AppColors.muted)
                : Text(
                    '$nomor',
                    style: const TextStyle(
                      fontFamily: AppTheme.fontJudul,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Materi $nomor',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.muted,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  materi.judul,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: terkunci ? AppColors.muted : AppColors.ink,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                _chip(),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            terkunci ? Icons.lock : Icons.chevron_right,
            color: AppColors.muted,
          ),
        ],
      ),
    );
  }
}
