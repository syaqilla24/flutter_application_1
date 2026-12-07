import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../models/project.dart';
import '../../../shared/widgets/status_chip.dart';
import '../../../shared/widgets/surface_card.dart';
import 'tahap_bar.dart';

class ProjectBerjalanCard extends StatelessWidget {
  final Project project;
  final VoidCallback onLanjutkan;

  const ProjectBerjalanCard({
    super.key,
    required this.project,
    required this.onLanjutkan,
  });

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      color: AppColors.tint,
      borderColor: AppColors.tintBorder,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.brush_outlined, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  project.judul,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          StatusChip(
            'Tahap ${project.tahap + 1} dari ${tahapProject.length}: '
            '${tahapProject[project.tahap]}',
            icon: Icons.flag_outlined,
            latar: Colors.white,
          ),
          const SizedBox(height: 14),
          TahapBar(tahap: project.tahap),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
              onPressed: onLanjutkan,
              child: const Text('Lanjutkan'),
            ),
          ),
        ],
      ),
    );
  }
}
