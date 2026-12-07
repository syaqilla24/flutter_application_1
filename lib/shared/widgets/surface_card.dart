import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

/// Kartu dasar yang dipakai berbagai fitur.
///
/// Sudut membulat dan bayangan lembut. Kalau [onTap] diisi, kartu bisa diketuk.
class SurfaceCard extends StatelessWidget {
  final Widget child;
  final Color color;
  final Color borderColor;
  final EdgeInsetsGeometry padding;
  final bool bayangan;
  final VoidCallback? onTap;

  const SurfaceCard({
    super.key,
    required this.child,
    this.color = Colors.white,
    this.borderColor = AppColors.line,
    this.padding = const EdgeInsets.all(16),
    this.bayangan = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isi = Padding(padding: padding, child: child);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
        boxShadow: bayangan
            ? const [
                BoxShadow(
                  color: Color(0x1444299D),
                  blurRadius: 14,
                  offset: Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: onTap == null ? isi : InkWell(onTap: onTap, child: isi),
      ),
    );
  }
}
