import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

/// Label kecil berbentuk pil, misalnya "Selesai" atau "Terkunci".
class StatusChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color warna;
  final Color latar;

  const StatusChip(
    this.label, {
    super.key,
    this.icon,
    this.warna = AppColors.primaryDark,
    this.latar = AppColors.tint,
  });

  /// Chip hijau untuk hal yang sudah selesai atau lulus.
  const StatusChip.sukses(this.label, {super.key, this.icon})
      : warna = AppColors.successDark,
        latar = AppColors.successBg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: latar,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: warna),
            const SizedBox(width: 5),
          ],
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: warna,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
