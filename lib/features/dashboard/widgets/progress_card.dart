import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../models/materi.dart';
import '../../../shared/widgets/surface_card.dart';

/// Progress belajar: lingkaran persen dan satu segmen warna untuk tiap materi.
class ProgressCard extends StatelessWidget {
  final List<Materi> materi;
  final VoidCallback onTap;

  const ProgressCard({super.key, required this.materi, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final selesai = materi.where((m) => m.selesai).length;
    final nilai = materi.isEmpty ? 0.0 : selesai / materi.length;
    final persen = (nilai * 100).round();

    return SurfaceCard(
      onTap: onTap,
      child: Row(
        children: [
          SizedBox(
            width: 84,
            height: 84,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 84,
                  height: 84,
                  child: CircularProgressIndicator(
                    value: nilai,
                    strokeWidth: 10,
                    backgroundColor: AppColors.tint,
                    color: AppColors.primary,
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Text(
                  '$persen%',
                  style: const TextStyle(
                    fontFamily: AppTheme.fontJudul,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Progress belajar',
                  style: TextStyle(color: AppColors.muted),
                ),
                const SizedBox(height: 4),
                Text(
                  '$selesai dari ${materi.length} materi selesai',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    for (var i = 0; i < materi.length; i++) ...[
                      Expanded(
                        child: Container(
                          height: 8,
                          decoration: BoxDecoration(
                            color: materi[i].selesai
                                ? materiColors[i % materiColors.length]
                                : AppColors.line,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                      if (i != materi.length - 1) const SizedBox(width: 4),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
