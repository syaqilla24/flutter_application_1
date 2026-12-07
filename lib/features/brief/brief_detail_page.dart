import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../data/project_storage.dart';
import '../../models/brief.dart';
import '../../shared/widgets/karakter.dart';
import '../../shared/widgets/status_chip.dart';
import '../../shared/widgets/surface_card.dart';
import 'widgets/brief_list_item.dart';
import '../project/analisis_page.dart';

/// Halaman 4.1.6 — Detail Design Brief.
class BriefDetailPage extends StatelessWidget {
  final Brief brief;

  const BriefDetailPage({super.key, required this.brief});

  Future<void> _mulai(BuildContext context) async {
    final berjalan = await ProjectStorage.getBerjalan();
    if (!context.mounted) return;

    if (berjalan != null) {
      final ganti = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Ganti project berjalan?'),
          content: Text(
            'Kamu masih mengerjakan "${berjalan.judul}". '
            'Memulai project baru akan menghapus pengerjaan tersebut.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Ganti'),
            ),
          ],
        ),
      );
      if (ganti != true || !context.mounted) return;
    }

    await ProjectStorage.mulaiProject(brief.judul);
    if (!context.mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AnalisisPage(judulBrief: brief.judul),
      ),
    );
  }

  static const _alur = [
    ('Analisis Brief', 'Pahami kebutuhan klien dan targetnya.'),
    ('Concept Planner', 'Susun ide dan arah visual desainmu.'),
    ('Design Reasoning', 'Jelaskan alasan di balik tiap keputusan desain.'),
    ('Checklist', 'Periksa lagi sebelum desainmu dikumpulkan.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        title: const Text('Design Brief'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 20, 8, 0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF5B3BC4), Color(0xFF7D5BE6)],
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
                        StatusChip(
                          brief.kategori,
                          icon: ikonKategori(brief.kategori),
                          latar: AppColors.kuningMuda,
                          warna: AppColors.kuningTua,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          brief.judul,
                          style: const TextStyle(
                            fontFamily: AppTheme.fontJudul,
                            fontSize: 23,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            height: 1.25,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Karakter(Ekspresi.berpikir, tinggi: 130),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Deskripsi brief',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.muted,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  brief.deskripsi,
                  style: const TextStyle(height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Alur pengerjaan',
            style: TextStyle(
              fontFamily: AppTheme.fontJudul,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 10),
          for (var i = 0; i < _alur.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SurfaceCard(
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: AppColors.tint,
                      child: Text(
                        '${i + 1}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _alur[i].$1,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                          ),
                          Text(
                            _alur[i].$2,
                            style: const TextStyle(color: AppColors.muted),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => _mulai(context),
            child: const Text('Mulai Analisis Brief'),
          ),
        ],
      ),
    );
  }
}
