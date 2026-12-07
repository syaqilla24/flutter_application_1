import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../models/materi.dart';
import '../../../shared/widgets/karakter.dart';

/// Kartu utama di Dashboard: ajakan melanjutkan materi, ditemani karakter.
class LanjutMateriCard extends StatelessWidget {
  final Materi materi;
  final int nomor;
  final bool semuaSelesai;
  final VoidCallback onTap;

  const LanjutMateriCard({
    super.key,
    required this.materi,
    required this.nomor,
    required this.semuaSelesai,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final tombol = semuaSelesai
        ? 'Ulangi materi'
        : (materi.status == statusBelum ? 'Mulai belajar' : 'Lanjutkan');

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 8, 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF5B3BC4), Color(0xFF7D5BE6)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x4D44299D),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    semuaSelesai ? 'Kerja bagus!' : 'Lanjutkan belajar',
                    style: const TextStyle(
                      color: Color(0xCCFFFFFF),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    semuaSelesai
                        ? 'Semua materi sudah selesai'
                        : 'Materi $nomor: ${materi.judul}',
                    style: const TextStyle(
                      fontFamily: AppTheme.fontJudul,
                      fontSize: 21,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 14),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.accent,
                      foregroundColor: AppColors.primaryDark,
                      minimumSize: const Size(0, 44),
                    ),
                    onPressed: onTap,
                    child: Text(tombol),
                  ),
                ],
              ),
            ),
          ),
          const Karakter(Ekspresi.semangat, tinggi: 150),
        ],
      ),
    );
  }
}
