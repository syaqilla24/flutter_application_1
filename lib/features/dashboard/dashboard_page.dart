import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../data/materi_storage.dart';
import '../../data/project_storage.dart';
import '../../models/materi.dart';
import '../../models/project.dart';
import '../../shared/widgets/async_body.dart';
import '../../shared/widgets/karakter.dart';
import '../../shared/widgets/placeholder_page.dart';
import '../../shared/widgets/section_title.dart';
import '../../shared/widgets/surface_card.dart';
import '../materi/materi_detail_page.dart';
import '../progress/progress_page.dart';
import '../project/analisis_page.dart';
import '../project/checklist_page.dart';
import '../project/concept_planner_page.dart';
import '../project/design_reasoning_page.dart';
import '../project/project_detail_page.dart';
import 'widgets/lanjut_materi_card.dart';
import 'widgets/progress_card.dart';
import 'widgets/project_berjalan_card.dart';
import 'widgets/project_terakhir_card.dart';

/// Halaman 4.1.2: Dashboard Siswa.
class DashboardPage extends StatefulWidget {
  /// Dipanggil untuk pindah tab (0 Dashboard, 1 Materi, 2 Brief, 3 Riwayat,
  /// 4 Progress). Diisi oleh MainShell.
  final ValueChanged<int>? onGantiTab;

  const DashboardPage({super.key, this.onGantiTab});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late Future<List<Materi>> _future = MateriStorage.getMateri();
  late Future<Project?> _futureProject = ProjectStorage.getBerjalan();
  late Future<List<(Project, Map<String, String>)>> _futureRiwayat =
      ProjectStorage.getRiwayatLengkap();

  void _muatUlang() {
    setState(() {
      _future = MateriStorage.getMateri();
      _futureProject = ProjectStorage.getBerjalan();
      _futureRiwayat = ProjectStorage.getRiwayatLengkap();
    });
  }

  Future<void> _bukaMateri(Materi materi) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => MateriDetailPage(materi: materi)),
    );
    if (!mounted) return;
    _muatUlang();
  }

  Future<void> _bukaTahap(Project project) async {
    final Widget halaman = switch (project.tahap) {
      0 => AnalisisPage(judulBrief: project.judul),
      1 => ConceptPlannerPage(judulBrief: project.judul),
      2 => DesignReasoningPage(judulBrief: project.judul),
      3 => ChecklistPage(judulBrief: project.judul),
      _ => Scaffold(
          appBar: AppBar(title: Text(tahapProject[project.tahap])),
          body: PlaceholderPage(tahapProject[project.tahap]),
        ),
    };

    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => halaman),
    );
    if (!mounted) return;
    _muatUlang();
  }

  void _bukaProject(Project project, Map<String, String> data) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProjectDetailPage(project: project, data: data),
      ),
    );
  }
  void _bukaProgress() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(),
          body: const ProgressPage(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AsyncBody<List<Materi>>(
      future: _future,
      builder: (daftarMateri) {
        // Materi yang disarankan: materi pertama yang belum selesai
        final materiLanjut = daftarMateri.firstWhere(
          (m) => !m.selesai,
          orElse: () => daftarMateri.last,
        );

        return ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
          children: [
            const Text(
              'Halo, calon desainer!',
              style: TextStyle(
                fontFamily: AppTheme.fontJudul,
                fontSize: 27,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Yuk lanjutkan belajarmu hari ini.',
              style: TextStyle(color: AppColors.muted),
            ),
            const SizedBox(height: 18),
            LanjutMateriCard(
              materi: materiLanjut,
              nomor: daftarMateri.indexOf(materiLanjut) + 1,
              semuaSelesai: daftarMateri.every((m) => m.selesai),
              onTap: () => _bukaMateri(materiLanjut),
            ),
            const SizedBox(height: 16),
            ProgressCard(
              materi: daftarMateri,
              onTap: _bukaProgress,
            ),
            const SectionTitle('Project berjalan'),
            FutureBuilder<Project?>(
              future: _futureProject,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const SizedBox(height: 80);
                }
                final project = snapshot.data;
                if (project == null) {
                  return SurfaceCard(
                    child: Row(
                      children: [
                        const Karakter(Ekspresi.berpikir, tinggi: 78),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Belum ada project berjalan',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.ink,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Pilih sebuah brief untuk memulai project pertamamu.',
                                style: TextStyle(
                                  color: AppColors.muted,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 8),
                              FilledButton(
                                style: FilledButton.styleFrom(
                                  minimumSize: const Size(0, 40),
                                ),
                                onPressed: () => widget.onGantiTab?.call(2),
                                child: const Text('Pilih Brief'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return ProjectBerjalanCard(
                  project: project,
                  onLanjutkan: () => _bukaTahap(project),
                );
              },
            ),
            const SectionTitle('Project terakhir'),
            FutureBuilder<List<(Project, Map<String, String>)>>(
              future: _futureRiwayat,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const SizedBox(height: 80);
                }
                final riwayat = snapshot.data ?? [];
                if (riwayat.isEmpty) {
                  return const SurfaceCard(
                    child: Text(
                      'Belum ada project yang selesai.',
                      style: TextStyle(color: AppColors.muted),
                    ),
                  );
                }
                final (terakhir, dataTerakhir) = riwayat.first;
                return ProjectTerakhirCard(
                  project: terakhir,
                  onTap: () => _bukaProject(terakhir, dataTerakhir),
                );
              },
            ),
          ],
        );
      },
    );
  }
}