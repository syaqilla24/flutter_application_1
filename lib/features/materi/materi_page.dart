import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../data/akses_materi.dart';
import '../../data/materi_storage.dart';
import '../../models/materi.dart';
import '../../shared/widgets/async_body.dart';
import '../../shared/widgets/page_title.dart';
import 'materi_detail_page.dart';
import 'widgets/materi_list_item.dart';
import 'widgets/quiz_final_card.dart';

/// Halaman 4.1.2: Daftar Materi.
class MateriPage extends StatefulWidget {
  const MateriPage({super.key});

  @override
  State<MateriPage> createState() => _MateriPageState();
}

class _MateriPageState extends State<MateriPage> {
  late Future<List<Materi>> _future = MateriStorage.getMateri();

  Future<void> _buka(List<Materi> daftar, int index) async {
    if (!materiTerbuka(daftar, index)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Selesaikan Materi $index dulu. Lulus quiz-nya, lalu materi ini '
            'terbuka.',
          ),
        ),
      );
      return;
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MateriDetailPage(materi: daftar[index]),
      ),
    );
    if (!mounted) return;
    // Muat ulang agar status yang berubah ikut tampil
    setState(() {
      _future = MateriStorage.getMateri();
    });
  }

  @override
  Widget build(BuildContext context) {
    return AsyncBody<List<Materi>>(
      future: _future,
      builder: (daftarMateri) {
        final selesai = daftarMateri.where((m) => m.selesai).length;

        return ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
          children: [
            const PageTitle(
              'Materi Pembelajaran',
              subtitle: 'Belajar berurutan, satu materi demi satu materi.',
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: selesai / daftarMateri.length,
                      minHeight: 10,
                      backgroundColor: AppColors.tintBorder,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '$selesai/${daftarMateri.length} selesai',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            for (var i = 0; i < daftarMateri.length; i++) ...[
              MateriListItem(
                materi: daftarMateri[i],
                nomor: i + 1,
                warna: materiColors[i % materiColors.length],
                terkunci: !materiTerbuka(daftarMateri, i),
                onTap: () => _buka(daftarMateri, i),
              ),
              const SizedBox(height: 14),
            ],
            const SizedBox(height: 6),
            QuizFinalCard(daftarMateri: daftarMateri),
          ],
        );
      },
    );
  }
}
