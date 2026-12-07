import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/materi_storage.dart';
import '../../../data/quiz_data.dart';
import '../../../data/quiz_final.dart';
import '../../../models/materi.dart';
import '../../../shared/widgets/karakter.dart';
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

    final skorTeks = skor == null
        ? null
        : 'Skor terbaik: $skor (${skor >= nilaiLulusFinal ? 'Lulus' : 'Belum lulus'})';

    if (!terbuka) {
      return SurfaceCard(
        color: AppColors.terkunci,
        bayangan: false,
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: AppColors.line,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.lock_outline, color: AppColors.muted),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Quiz Final',
                    style: TextStyle(
                      fontFamily: AppTheme.fontJudul,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: AppColors.muted,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Selesaikan semua materi untuk membuka Quiz Final '
                    '($selesai dari $total selesai).',
                    style: const TextStyle(color: AppColors.muted, height: 1.4),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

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
                  const Text(
                    'Quiz Final',
                    style: TextStyle(
                      fontFamily: AppTheme.fontJudul,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '50 soal dari semua materi. Nilai minimal $nilaiLulusFinal.',
                    style: const TextStyle(
                      color: Color(0xE6FFFFFF),
                      height: 1.4,
                    ),
                  ),
                  if (skorTeks != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      skorTeks,
                      style: const TextStyle(
                        color: AppColors.accent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                  const SizedBox(height: 14),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.accent,
                      foregroundColor: AppColors.primaryDark,
                      minimumSize: const Size(0, 44),
                    ),
                    onPressed: _mulai,
                    child: Text(
                      skor == null ? 'Kerjakan Quiz Final' : 'Ulangi Quiz Final',
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Karakter(Ekspresi.senang, tinggi: 120),
        ],
      ),
    );
  }
}
