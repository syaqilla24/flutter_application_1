import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../models/cek_soal.dart';
import '../../shared/widgets/karakter.dart';
import '../../shared/widgets/status_chip.dart';
import '../../shared/widgets/surface_card.dart';

/// Cek Cepat: soal singkat di akhir materi untuk memastikan siswa paham.
///
/// Tanpa nilai. Soal yang salah akan muncul lagi sampai semuanya terjawab
/// benar. Halaman ditutup dengan nilai `true` kalau siswa sudah tuntas.
class CekCepatPage extends StatefulWidget {
  final String judulMateri;
  final List<CekSoal> soal;
  final Color warna;

  const CekCepatPage({
    super.key,
    required this.judulMateri,
    required this.soal,
    required this.warna,
  });

  @override
  State<CekCepatPage> createState() => _CekCepatPageState();
}

class _CekCepatPageState extends State<CekCepatPage> {
  final _acak = Random();
  late final List<CekSoal> _antrian = _siapkan();
  late final int _total = widget.soal.length;
  int _benarCount = 0;
  int _salahCount = 0;
  int? _pilihan;
  bool? _benar; // null = belum diperiksa
  bool _tuntas = false;

  List<CekSoal> _siapkan() {
    final daftar = List.of(widget.soal)..shuffle(_acak);
    return [for (final s in daftar) _acakPilihan(s)];
  }

  CekSoal _acakPilihan(CekSoal s) {
    final urutan = List.generate(s.pilihan.length, (i) => i)..shuffle(_acak);
    return CekSoal(
      s.pertanyaan,
      [for (final i in urutan) s.pilihan[i]],
      urutan.indexOf(s.jawaban),
      bagian: s.bagian,
      pembahasan: s.pembahasan,
    );
  }

  void _periksa() {
    final benar = _pilihan == _antrian.first.jawaban;
    setState(() {
      _benar = benar;
      if (!benar) _salahCount++;
    });
  }

  void _lanjut() {
    setState(() {
      final soal = _antrian.removeAt(0);
      if (_benar == true) {
        _benarCount++;
      } else {
        // Soal yang salah dikembalikan ke antrian dengan pilihan diacak ulang.
        _antrian.add(_acakPilihan(soal));
      }
      _pilihan = null;
      _benar = null;
      if (_antrian.isEmpty) _tuntas = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cek Cepat')),
      body: _tuntas ? _tampilanTuntas() : _tampilanSoal(),
    );
  }

  Widget _tampilanTuntas() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      children: [
        const Center(child: Karakter(Ekspresi.senang, tinggi: 170)),
        const SizedBox(height: 16),
        const Text(
          'Kamu sudah paham!',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: AppTheme.fontJudul,
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _salahCount == 0
              ? 'Semua soal Cek Cepat langsung benar. Quiz materi sudah terbuka.'
              : 'Semua soal Cek Cepat sudah terjawab benar. Quiz materi sudah '
                  'terbuka.',
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.muted, height: 1.5),
        ),
        const SizedBox(height: 28),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Kembali ke materi'),
        ),
      ],
    );
  }

  Widget _tampilanSoal() {
    final soal = _antrian.first;
    final sudahPeriksa = _benar != null;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Row(
          children: [
            StatusChip(
              '$_benarCount dari $_total benar',
              icon: Icons.bolt,
              warna: AppColors.kuningTua,
              latar: AppColors.kuningMuda,
            ),
            const Spacer(),
            const Karakter(Ekspresi.berpikir, tinggi: 52),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: _benarCount / _total,
            minHeight: 10,
            backgroundColor: AppColors.tintBorder,
            color: widget.warna,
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
          _Opsi(
            huruf: String.fromCharCode(65 + i),
            teks: soal.pilihan[i],
            dipilih: _pilihan == i,
            hasil: !sudahPeriksa || _pilihan != i ? null : _benar,
            onTap: sudahPeriksa ? null : () => setState(() => _pilihan = i),
          ),
          const SizedBox(height: 12),
        ],
        if (_benar == true) ...[
          _Umpan(
            benar: true,
            judul: 'Tepat!',
            isi: soal.pembahasan,
          ),
          const SizedBox(height: 14),
        ],
        if (_benar == false) ...[
          _Umpan(
            benar: false,
            judul: 'Belum tepat',
            isi: 'Baca lagi bagian "${soal.bagian}", lalu coba lagi. Soal ini '
                'akan muncul kembali.',
          ),
          const SizedBox(height: 14),
        ],
        const SizedBox(height: 4),
        if (!sudahPeriksa)
          FilledButton(
            onPressed: _pilihan == null ? null : _periksa,
            child: const Text('Periksa Jawaban'),
          )
        else
          FilledButton(
            onPressed: _lanjut,
            child: Text(
              _benar == true && _antrian.length == 1 ? 'Selesai' : 'Lanjut',
            ),
          ),
      ],
    );
  }
}

class _Opsi extends StatelessWidget {
  final String huruf;
  final String teks;
  final bool dipilih;

  /// null = belum diperiksa, true = benar, false = salah.
  final bool? hasil;
  final VoidCallback? onTap;

  const _Opsi({
    required this.huruf,
    required this.teks,
    required this.dipilih,
    required this.hasil,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color latar = Colors.white;
    Color garis = AppColors.line;
    Color lencana = AppColors.tint;
    Color hurufWarna = AppColors.primaryDark;

    if (hasil == true) {
      latar = AppColors.successBg;
      garis = AppColors.success;
      lencana = AppColors.success;
      hurufWarna = Colors.white;
    } else if (hasil == false) {
      latar = AppColors.dangerBg;
      garis = AppColors.danger;
      lencana = AppColors.danger;
      hurufWarna = Colors.white;
    } else if (dipilih) {
      latar = AppColors.tint;
      garis = AppColors.primary;
      lencana = AppColors.primary;
      hurufWarna = Colors.white;
    }

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: latar,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: garis, width: 2),
        ),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: lencana, shape: BoxShape.circle),
              child: Text(
                huruf,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: hurufWarna,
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

class _Umpan extends StatelessWidget {
  final bool benar;
  final String judul;
  final String isi;

  const _Umpan({required this.benar, required this.judul, required this.isi});

  @override
  Widget build(BuildContext context) {
    final warna = benar ? AppColors.successDark : AppColors.danger;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: benar ? AppColors.successBg : AppColors.dangerBg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(benar ? Icons.check_circle : Icons.info_outline,
                  color: warna, size: 20),
              const SizedBox(width: 8),
              Text(
                judul,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: warna,
                ),
              ),
            ],
          ),
          if (isi.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(isi, style: const TextStyle(height: 1.45)),
          ],
        ],
      ),
    );
  }
}
