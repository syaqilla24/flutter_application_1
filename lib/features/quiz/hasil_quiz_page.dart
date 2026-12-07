import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../models/soal.dart';
import '../../shared/widgets/karakter.dart';
import '../../shared/widgets/section_title.dart';
import '../../shared/widgets/status_chip.dart';
import '../../shared/widgets/surface_card.dart';

/// Halaman 4.1.12 — Hasil Quiz.
///
/// Menutup halaman dengan nilai `true` kalau siswa memilih Ulangi Quiz.
class HasilQuizPage extends StatelessWidget {
  final String judul;
  final List<Soal> soal;

  /// Indeks pilihan yang dijawab siswa untuk tiap soal.
  final List<int> jawaban;
  final int nilaiLulus;

  const HasilQuizPage({
    super.key,
    required this.judul,
    required this.soal,
    required this.jawaban,
    required this.nilaiLulus,
  });

  @override
  Widget build(BuildContext context) {
    final benar = [
      for (var i = 0; i < soal.length; i++)
        if (jawaban[i] == soal[i].jawaban) i,
    ].length;
    final skor = (benar / soal.length * 100).round();
    final lulus = skor >= nilaiLulus;

    return Scaffold(
      appBar: AppBar(title: const Text('Hasil Quiz')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Text(
            judul,
            style: const TextStyle(
              fontFamily: AppTheme.fontJudul,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.fromLTRB(20, 20, 8, 0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: lulus
                    ? const [Color(0xFF5B3BC4), Color(0xFF7D5BE6)]
                    : const [Color(0xFF6F6A8F), Color(0xFF8C86AE)],
              ),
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
                        const Text(
                          'Skor akhir',
                          style: TextStyle(color: Color(0xCCFFFFFF)),
                        ),
                        Text(
                          '$skor',
                          style: const TextStyle(
                            fontFamily: AppTheme.fontJudul,
                            fontSize: 64,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            height: 1.1,
                          ),
                        ),
                        Text(
                          '$benar dari ${soal.length} soal benar',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),
                        lulus
                            ? const StatusChip.sukses(
                                'Lulus',
                                icon: Icons.check_circle,
                              )
                            : const StatusChip(
                                'Belum lulus',
                                icon: Icons.refresh,
                                warna: AppColors.danger,
                                latar: Colors.white,
                              ),
                      ],
                    ),
                  ),
                ),
                Karakter(lulus ? Ekspresi.senang : Ekspresi.berpikir, tinggi: 130),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SurfaceCard(
            color: lulus ? AppColors.successBg : AppColors.kuningMuda,
            borderColor: lulus ? AppColors.success : AppColors.kuningBorder,
            bayangan: false,
            child: Text(
              lulus
                  ? 'Nilai minimal $nilaiLulus tercapai. Kerja bagus!'
                  : 'Nilai minimal $nilaiLulus. Pelajari lagi materinya, lalu '
                      'coba kembali.',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
                height: 1.4,
              ),
            ),
          ),
          const SectionTitle('Ringkasan jawaban'),
          for (var i = 0; i < soal.length; i++) ...[
            _RingkasanSoal(
              nomor: i + 1,
              soal: soal[i],
              dipilih: jawaban[i],
            ),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Ulangi Quiz'),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Selesai'),
          ),
        ],
      ),
    );
  }
}

class _RingkasanSoal extends StatelessWidget {
  final int nomor;
  final Soal soal;
  final int dipilih;

  const _RingkasanSoal({
    required this.nomor,
    required this.soal,
    required this.dipilih,
  });

  @override
  Widget build(BuildContext context) {
    final benar = dipilih == soal.jawaban;

    return SurfaceCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: benar ? AppColors.successBg : AppColors.dangerBg,
              shape: BoxShape.circle,
            ),
            child: Icon(
              benar ? Icons.check : Icons.close,
              size: 18,
              color: benar ? AppColors.successDark : AppColors.danger,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$nomor. ${soal.pertanyaan}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Jawabanmu: ${soal.pilihan[dipilih]}',
                  style: const TextStyle(color: AppColors.muted),
                ),
                if (!benar) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Jawaban benar: ${soal.pilihan[soal.jawaban]}',
                    style: const TextStyle(
                      color: AppColors.successDark,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                if (soal.pembahasan.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.tint,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Pembahasan: ${soal.pembahasan}',
                      style: const TextStyle(height: 1.4),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
