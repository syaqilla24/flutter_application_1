import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../data/dummy_data.dart';
import '../../data/project_storage.dart';
import '../../models/brief.dart';
import '../../shared/widgets/karakter.dart';
import '../../shared/widgets/surface_card.dart';
import '../../shared/widgets/tahap_stepper.dart';

/// Tujuh kolom Analisis Design Brief (kunci penyimpanan -> label).
const _kolomAnalisis = <String, String>{
  'analisis_tujuan': 'Tujuan desain',
  'analisis_audiens': 'Target audiens',
  'analisis_pesan': 'Pesan utama',
  'analisis_media': 'Media',
  'analisis_kebutuhan': 'Kebutuhan',
  'analisis_batasan': 'Batasan',
  'analisis_output': 'Output',
};

/// Ikon dan petunjuk singkat untuk tiap kolom.
const _ikonKolom = <String, IconData>{
  'analisis_tujuan': Icons.flag_outlined,
  'analisis_audiens': Icons.groups_outlined,
  'analisis_pesan': Icons.chat_bubble_outline,
  'analisis_media': Icons.devices_outlined,
  'analisis_kebutuhan': Icons.checklist_outlined,
  'analisis_batasan': Icons.block_outlined,
  'analisis_output': Icons.inventory_2_outlined,
};

const _petunjukKolom = <String, String>{
  'analisis_tujuan': 'Apa yang ingin dicapai desain ini?',
  'analisis_audiens': 'Siapa yang akan melihatnya?',
  'analisis_pesan': 'Satu hal yang harus diingat audiens.',
  'analisis_media': 'Cetak, digital, atau keduanya?',
  'analisis_kebutuhan': 'Elemen apa yang wajib ada?',
  'analisis_batasan': 'Ukuran, warna, waktu, atau anggaran.',
  'analisis_output': 'File apa yang diserahkan di akhir?',
};

/// Halaman 4.1.7 — Form Analisis Design Brief.
class AnalisisPage extends StatefulWidget {
  final String judulBrief;

  const AnalisisPage({super.key, required this.judulBrief});

  @override
  State<AnalisisPage> createState() => _AnalisisPageState();
}

class _AnalisisPageState extends State<AnalisisPage> {
  final _controllers = {
    for (final kunci in _kolomAnalisis.keys) kunci: TextEditingController(),
  };
  bool _memuat = true;
  Brief? _brief;

  int get _terisi =>
      _controllers.values.where((c) => c.text.trim().isNotEmpty).length;

  @override
  void initState() {
    super.initState();
    for (final b in daftarBrief) {
      if (b.judul == widget.judulBrief) _brief = b;
    }
    for (final c in _controllers.values) {
      c.addListener(_segarkan);
    }
    _muat();
  }

  void _segarkan() {
    if (mounted) setState(() {});
  }

  Future<void> _muat() async {
    final data = await ProjectStorage.getData();
    for (final kunci in _kolomAnalisis.keys) {
      _controllers[kunci]!.text = data[kunci] ?? '';
    }
    if (!mounted) return;
    setState(() => _memuat = false);
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _simpan() async {
    final jawaban = {
      for (final e in _controllers.entries) e.key: e.value.text.trim(),
    };

    if (jawaban.values.any((v) => v.isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lengkapi semua kolom dulu')),
      );
      return;
    }

    await ProjectStorage.simpanData(jawaban);

    // Naik ke tahap Concept Planner, tapi jangan mundur kalau sudah lebih jauh.
    final project = await ProjectStorage.getBerjalan();
    if (project != null && project.tahap < 1) {
      await ProjectStorage.setTahap(1);
    }

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Analisis tersimpan')),
    );
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.paper,
        title: const Text('Analisis Brief'),
      ),
      body: _memuat
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                const TahapStepper(aktif: 0),
                const SizedBox(height: 18),
                Text(
                  widget.judulBrief,
                  style: const TextStyle(
                    fontFamily: AppTheme.fontJudul,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 12),
                if (_brief != null) ...[
                  SurfaceCard(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Theme(
                      data: Theme.of(context)
                          .copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        title: const Text(
                          'Baca ulang brief',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.ink,
                          ),
                        ),
                        leading: const Icon(Icons.description_outlined,
                            color: AppColors.primary),
                        childrenPadding:
                            const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        expandedCrossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            _brief!.deskripsi,
                            style: const TextStyle(height: 1.5),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                SurfaceCard(
                  color: AppColors.kuningMuda,
                  borderColor: AppColors.kuningBorder,
                  child: Row(
                    children: [
                      const Karakter(Ekspresi.berpikir, tinggi: 70),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Tips: jawab singkat dan jelas. Satu atau dua '
                          'kalimat per kolom sudah cukup.',
                          style: TextStyle(
                            color: AppColors.kuningTua,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Isi analisismu',
                        style: TextStyle(
                          fontFamily: AppTheme.fontJudul,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                    Text(
                      '$_terisi/${_kolomAnalisis.length} terisi',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                for (final e in _kolomAnalisis.entries) ...[
                  SurfaceCard(
                    child: TextField(
                      controller: _controllers[e.key],
                      minLines: 2,
                      maxLines: 4,
                      decoration: InputDecoration(
                        labelText: e.value,
                        hintText: _petunjukKolom[e.key],
                        alignLabelWithHint: true,
                        prefixIcon: Icon(_ikonKolom[e.key],
                            color: AppColors.primary),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 10),
                FilledButton(
                  onPressed: _simpan,
                  child: const Text('Simpan & Lanjut'),
                ),
              ],
            ),
    );
  }
}