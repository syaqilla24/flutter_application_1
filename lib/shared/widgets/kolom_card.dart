import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import 'surface_card.dart';

/// Kolom isian di dalam kartu, lengkap dengan ikon dan petunjuk.
class KolomCard extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? petunjuk;
  final IconData icon;
  final int minLines;
  final int maxLines;

  const KolomCard({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    this.petunjuk,
    this.minLines = 2,
    this.maxLines = 4,
  });

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: TextField(
        controller: controller,
        minLines: minLines,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          hintText: petunjuk,
          alignLabelWithHint: true,
          prefixIcon: Icon(icon, color: AppColors.primary),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          filled: false,
        ),
      ),
    );
  }
}
