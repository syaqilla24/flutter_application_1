import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../models/project.dart';
import '../../../shared/widgets/surface_card.dart';

class ProjectTerakhirCard extends StatelessWidget {
  final Project project;
  final VoidCallback onTap;

  const ProjectTerakhirCard({
    super.key,
    required this.project,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: project.selesai ? AppColors.successBg : AppColors.tint,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              project.selesai ? Icons.check_circle : Icons.timelapse,
              color: project.selesai ? AppColors.successDark : AppColors.muted,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.judul,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  project.selesai
                      ? 'Selesai, tersimpan di riwayat'
                      : 'Belum selesai',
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
