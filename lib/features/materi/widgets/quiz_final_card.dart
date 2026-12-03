import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../data/materi_storage.dart';
import '../../../data/quiz_data.dart';
import '../../../data/quiz_final.dart';
import '../../../models/materi.dart';
import '../../../shared/widgets/surface_card.dart';
import '../../quiz/quiz_page.dart';

/// Ubah ke true HANYA untuk mencoba Quiz Final tanpa menyelesaikan materi.
/// Kembalikan ke false setelah selesai tes.
const bukaUntukTes = false;

class QuizFinalCard extends StatefulWidget {
  final List<Materi> daftarMateri;

  const QuizFinalCard({super.key, required this.daftarMateri});

  @override
  State<QuizFinalCard> createState() => _QuizFinalCardState();
}

class _QuizFinalCardState extends State<QuizFinalCard> {
  int? _skor;

  @override
  void initState() {
    super.initState();
    _muatSkor();
  }

  Future<void> _muatSkor() async {
    final skor = await MateriStorage.getSkor(idQuizFinal);
    if (!mounted) return;
    setState(() => _skor = skor);
  }

  Future<void> _mulai() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => QuizPage(
          judul: 'Quiz Final',
          soal: susunSoalFinal(),
          soalBaru: susunSoalFinal,
          nilaiLulus: nilaiLulusFinal,
          onSelesai: (skor) => MateriStorage.simpanSkor(idQuizFinal, skor),
        ),
      ),
    );
    await _muatSkor();
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.daftarMateri.length;
    final selesai = widget.daftarMateri.where((m) => m.selesai).length;
    final terbuka = bukaUntukTes || (total > 0 && selesai == total);
    final skor = _skor;

    return SurfaceCard(
      color: terbuka ? AppColors.tint : Colors.white,
      borderColor: terbuka ? AppColors.tintBorder : AppColors.line,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                terbuka ? Icons.emoji_events_outlined : Icons.lock_outline,
                color: AppColors.ink,
              ),
              const SizedBox(width: 8),
              const Text(
                'Quiz Final',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            terbuka
                ? '50 soal dari semua materi. Nilai minimal $nilaiLulusFinal.'
                : 'Selesaikan semua materi untuk membuka Quiz Final '
                    '($selesai dari $total selesai).',
            style: const TextStyle(height: 1.5, color: AppColors.ink),
          ),
          if (skor != null) ...[
            const SizedBox(height: 8),
            Text(
              'Skor terbaik: $skor '
              '(${skor >= nilaiLulusFinal ? 'Lulus' : 'Belum lulus'})',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.muted,
              ),
            ),
          ],
          const SizedBox(height: 12),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.ink),
            onPressed: terbuka ? _mulai : null,
            child: Text(
              skor == null ? 'Kerjakan Quiz Final' : 'Ulangi Quiz Final',
            ),
          ),
        ],
      ),
    );
  }
}
