import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../models/brief.dart';
import '../../../shared/widgets/surface_card.dart';

/// Ikon dan warna untuk tiap kategori brief.
IconData ikonKategori(String kategori) {
  final k = kategori.toLowerCase();
  if (k.contains('poster')) return Icons.image_outlined;
  if (k.contains('event')) return Icons.celebration_outlined;
  if (k.contains('umkm')) return Icons.storefront_outlined;
  if (k.contains('sosmed') || k.contains('sosial')) {
    return Icons.share_outlined;
  }
  return Icons.brush_outlined;
}

class BriefListItem extends StatelessWidget {
  final Brief brief;
  final VoidCallback onTap;

  const BriefListItem({super.key, required this.brief, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.kuningMuda,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(ikonKategori(brief.kategori),
                color: AppColors.kuningTua),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  brief.judul,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Kategori: ${brief.kategori}',
                  style: const TextStyle(color: AppColors.muted),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppColors.muted),
        ],
      ),
    );
  }
}
