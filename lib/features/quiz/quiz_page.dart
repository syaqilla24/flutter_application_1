import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../models/soal.dart';
import '../../shared/widgets/karakter.dart';
import '../../shared/widgets/status_chip.dart';
import '../../shared/widgets/surface_card.dart';
import 'hasil_quiz_page.dart';

/// Halaman 4.1.11 — Quiz pilihan ganda.
///
/// Dipakai untuk quiz tiap materi maupun Quiz Final. Urutan soal dan urutan
/// pilihan diacak setiap kali quiz dimulai.
class QuizPage extends StatefulWidget {
  final String judul;
  final List<Soal> soal;
  final int nilaiLulus;

  /// Dipanggil sekali setiap quiz selesai dikerjakan, dengan skor 0 sampai 100.
  final Future<void> Function(int skor)? onSelesai;

  /// Opsional: menyusun ulang daftar soal saat quiz diulang (untuk Quiz Final).
  final List<Soal> Function()? soalBaru;

  const QuizPage({
    super.key,
    required this.judul,
    required this.soal,
    required this.nilaiLulus,
    this.onSelesai,
    this.soalBaru,
  });

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final _acak = Random();
  late List<Soal> _soal = _siapkan();
  int _nomor = 0;
  int? _pilihan;
  final List<int> _jawaban = [];

  /// Acak urutan soal, lalu acak urutan pilihan di tiap soal.
  List<Soal> _siapkan([List<Soal>? baru]) {
    final daftar = List.of(baru ?? widget.soal)..shuffle(_acak);
    return [for (final s in daftar) _acakPilihan(s)];
  }

  Soal _acakPilihan(Soal s) {
    final urutan = List.generate(s.pilihan.length, (i) => i)..shuffle(_acak);
    return Soal(
      s.pertanyaan,
      [for (final i in urutan) s.pilihan[i]],
      urutan.indexOf(s.jawaban),
      pembahasan: s.pembahasan,
    );
  }

  bool get _soalTerakhir => _nomor == _soal.length - 1;

  Future<void> _lanjut() async {
    _jawaban.add(_pilihan!);

    if (!_soalTerakhir) {
      setState(() {
        _nomor++;
        _pilihan = null;
      });
      return;
    }

    final benar = [
      for (var i = 0; i < _soal.length; i++)
        if (_jawaban[i] == _soal[i].jawaban) i,
    ].length;
    final skor = (benar / _soal.length * 100).round();

    await widget.onSelesai?.call(skor);
    if (!mounted) return;

    final ulangi = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => HasilQuizPage(
          judul: widget.judul,
          soal: _soal,
          jawaban: List.of(_jawaban),
          nilaiLulus: widget.nilaiLulus,
        ),
      ),
    );
    if (!mounted) return;

    if (ulangi == true) {
      setState(() {
        _soal = _siapkan(widget.soalBaru?.call());
        _nomor = 0;
        _pilihan = null;
        _jawaban.clear();
      });
    } else {
      Navigator.pop(context, skor);
    }
  }

  @override
  Widget build(BuildContext context) {
    final soal = _soal[_nomor];

    return Scaffold(
      appBar: AppBar(title: Text(widget.judul)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Row(
            children: [
              StatusChip(
                'Soal ${_nomor + 1} dari ${_soal.length}',
                icon: Icons.edit_note,
              ),
              const Spacer(),
              const Karakter(Ekspresi.berpikir, tinggi: 52),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: (_nomor + 1) / _soal.length,
              minHeight: 10,
              backgroundColor: AppColors.tintBorder,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 20),
          SurfaceCard(
            child: Text(
              soal.pertanyaan,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
                height: 1.45,
              ),
            ),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < soal.pilihan.length; i++) ...[
            _OpsiJawaban(
              huruf: String.fromCharCode(65 + i),
              teks: soal.pilihan[i],
              dipilih: _pilihan == i,
              onTap: () => setState(() => _pilihan = i),
            ),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 8),
          FilledButton(
            onPressed: _pilihan == null ? null : _lanjut,
            child: Text(
              _soalTerakhir ? 'Jawab & Lihat Hasil' : 'Jawab & Lanjut',
            ),
          ),
        ],
      ),
    );
  }
}

class _OpsiJawaban extends StatelessWidget {
  final String huruf;
  final String teks;
  final bool dipilih;
  final VoidCallback onTap;

  const _OpsiJawaban({
    required this.huruf,
    required this.teks,
    required this.dipilih,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: dipilih ? AppColors.tint : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: dipilih ? AppColors.primary : AppColors.line,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: dipilih ? AppColors.primary : AppColors.tint,
                shape: BoxShape.circle,
              ),
              child: Text(
                huruf,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: dipilih ? Colors.white : AppColors.primaryDark,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                teks,
                style: TextStyle(
                  height: 1.4,
                  color: AppColors.ink,
                  fontWeight: dipilih ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
