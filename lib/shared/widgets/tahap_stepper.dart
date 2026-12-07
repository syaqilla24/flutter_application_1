import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

/// Penanda empat tahap project: Analisis, Konsep, Alasan, Checklist.
class TahapStepper extends StatelessWidget {
  /// Indeks tahap yang sedang dikerjakan (0 sampai 3).
  final int aktif;

  const TahapStepper({super.key, required this.aktif});

  static const _label = ['Analisis', 'Konsep', 'Alasan', 'Checklist'];

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < _label.length; i++)
          Expanded(
            child: Column(
              children: [
                _Bulatan(nomor: i + 1, selesai: i < aktif, aktif: i == aktif),
                const SizedBox(height: 6),
                Text(
                  _label[i],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: i == aktif ? FontWeight.w700 : FontWeight.w500,
                    color: i == aktif ? AppColors.ink : AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _Bulatan extends StatelessWidget {
  final int nomor;
  final bool selesai;
  final bool aktif;

  const _Bulatan({
    required this.nomor,
    required this.selesai,
    required this.aktif,
  });

  @override
  Widget build(BuildContext context) {
    final Color latar;
    final Color isi;
    if (selesai) {
      latar = AppColors.primary;
      isi = Colors.white;
    } else if (aktif) {
      latar = AppColors.accent;
      isi = AppColors.primaryDark;
    } else {
      latar = AppColors.line;
      isi = AppColors.muted;
    }

    return Container(
      width: 34,
      height: 34,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: latar,
        shape: BoxShape.circle,
        border: aktif
            ? Border.all(color: AppColors.primary, width: 2)
            : null,
      ),
      child: selesai
          ? Icon(Icons.check, size: 18, color: isi)
          : Text(
              '$nomor',
              style: TextStyle(fontWeight: FontWeight.w700, color: isi),
            ),
    );
  }
}
