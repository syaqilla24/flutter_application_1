import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/aturan_belajar.dart';
import '../../core/theme/app_theme.dart';
import '../../data/cek_cepat_data.dart';
import '../../data/materi_storage.dart';
import '../../data/quiz_data.dart';
import '../../data/seed_data.dart';
import '../../models/cek_soal.dart';
import '../../models/materi.dart';
import '../../models/soal.dart';
import '../../shared/widgets/karakter.dart';
import '../../shared/widgets/status_chip.dart';
import '../../shared/widgets/surface_card.dart';
import '../quiz/quiz_page.dart';
import 'cek_cepat_page.dart';

/// Halaman 4.1.3: Detail Materi.
///
/// Alur belajar: bagian materi dibuka satu per satu (tombol lanjut menunggu
/// beberapa detik), lalu Cek Cepat, baru quiz materi terbuka.
class MateriDetailPage extends StatefulWidget {
  final Materi materi;

  const MateriDetailPage({super.key, required this.materi});

  @override
  State<MateriDetailPage> createState() => _MateriDetailPageState();
}

class _MateriDetailPageState extends State<MateriDetailPage> {
  late int _status = widget.materi.status;
  int? _skor;
  int _bagianDibaca = 0; // jumlah bagian yang sudah dikonfirmasi dibaca
  bool _sudahBaca = false; // bacaan selesai dan Cek Cepat lulus
  bool _memuat = true;
  int _sisaDetik = 0;
  Timer? _timer;
  final _scroll = ScrollController();
  final Map<int, GlobalKey> _kunci = {};

  Materi get _m => widget.materi;
  int get _totalBagian => _m.bagian.length;
  Color get _warna => materiColors[(_m.id - 1) % materiColors.length];
  bool get _selesaiMembaca => _bagianDibaca >= _totalBagian;
  bool get _bolehQuiz => modeUjiCoba || _sudahBaca;

  GlobalKey _kunciUntuk(int i) => _kunci.putIfAbsent(i, () => GlobalKey());

  @override
  void initState() {
    super.initState();
    // Materi dibuka pertama kali -> "Sedang Dipelajari"
    if (_status == statusBelum) {
      _status = statusSedang;
      MateriStorage.setStatusMateri(_m.id, statusSedang);
    }
    _muat();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _muat() async {
    final skor = await MateriStorage.getSkor(_m.id);
    final dibaca = await MateriStorage.getBagianDibaca(_m.id);
    final baca = await MateriStorage.getSudahBaca(_m.id);
    if (!mounted) return;

    final total = _totalBagian;
    setState(() {
      _skor = skor;
      // Materi yang quiz-nya sudah lulus dianggap sudah dibaca.
      _sudahBaca = baca || _status == statusSelesai;
      _bagianDibaca = (_sudahBaca || modeUjiCoba)
          ? total
          : (dibaca > total ? total : dibaca);
      _memuat = false;
    });
    _mulaiHitung();
  }

  /// Mulai hitung mundur untuk bagian yang sedang dibaca.
  void _mulaiHitung() {
    _timer?.cancel();
    if (_selesaiMembaca || modeUjiCoba) {
      setState(() => _sisaDetik = 0);
      return;
    }
    setState(() => _sisaDetik = waktuTungguBagianDetik);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (_sisaDetik <= 1) {
        t.cancel();
        setState(() => _sisaDetik = 0);
      } else {
        setState(() => _sisaDetik--);
      }
    });
  }

  void _gulirKe(int indeks) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final konteks = _kunciUntuk(indeks).currentContext;
      if (konteks == null) return;
      Scrollable.ensureVisible(
        konteks,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOut,
        alignment: 0.05,
      );
    });
  }

  Future<void> _lanjutBagian() async {
    final baru = _bagianDibaca + 1;
    await MateriStorage.setBagianDibaca(_m.id, baru);
    if (!mounted) return;

    setState(() => _bagianDibaca = baru);

    if (baru < _totalBagian) {
      _mulaiHitung();
      _gulirKe(baru);
      return;
    }

    _timer?.cancel();
    setState(() => _sisaDetik = 0);

    // Materi tanpa Cek Cepat: selesai membaca sudah cukup membuka quiz.
    if (bankCekCepat[_m.id] == null) {
      await MateriStorage.setSudahBaca(_m.id);
      if (!mounted) return;
      setState(() => _sudahBaca = true);
    }
    _gulirKe(_totalBagian);
  }

  Future<void> _mulaiCekCepat(List<CekSoal> cek) async {
    final lulus = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => CekCepatPage(
          judulMateri: _m.judul,
          soal: cek,
          warna: _warna,
        ),
      ),
    );
    if (!mounted || lulus != true) return;

    await MateriStorage.setSudahBaca(_m.id);
    if (!mounted) return;
    setState(() => _sudahBaca = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Cek Cepat lulus! Quiz materi terbuka.')),
    );
    _gulirKe(_totalBagian + 1);
  }

  // Dipakai materi yang quiz-nya belum dibuat.
  Future<void> _selesaikan() async {
    await MateriStorage.setStatusMateri(_m.id, statusSelesai);
    if (!mounted) return;
    setState(() {
      _status = statusSelesai;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Materi ditandai selesai')),
    );
  }

  /// Dipanggil setiap quiz materi selesai dikerjakan.
  Future<void> _catatSkor(int skor) async {
    final id = _m.id;
    await MateriStorage.simpanSkor(id, skor);
    if (skor >= nilaiLulusMateri) {
      await MateriStorage.setStatusMateri(id, statusSelesai);
    }
    final terbaik = await MateriStorage.getSkor(id);
    if (!mounted) return;
    setState(() {
      _skor = terbaik;
      if (skor >= nilaiLulusMateri) _status = statusSelesai;
    });
  }

  Future<void> _kerjakanQuiz(List<Soal> soal) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => QuizPage(
          judul: 'Quiz Materi ${_m.id}',
          soal: soal,
          nilaiLulus: nilaiLulusMateri,
          onSelesai: _catatSkor,
        ),
      ),
    );
  }

  String _poin(List<String> daftar) => daftar.map((t) => '• $t').join('\n');

  @override
  Widget build(BuildContext context) {
    final selesai = _status == statusSelesai;
    final soalQuiz = bankSoalMateri[_m.id];

    return Scaffold(
      appBar: AppBar(title: Text('Materi ${_m.id}')),
      body: _memuat
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              controller: _scroll,
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _header(selesai),
                  const SizedBox(height: 16),
                  ..._isi(),
                  ..._penutup(soalQuiz, selesai),
                ],
              ),
            ),
    );
  }

  Widget _header(bool selesai) {
    final terang = Color.lerp(_warna, Colors.white, 0.85)!;
    final persen = _totalBagian == 0 ? 1.0 : _bagianDibaca / _totalBagian;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: terang,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _warna,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  '${_m.id}',
                  style: const TextStyle(
                    fontFamily: AppTheme.fontJudul,
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Materi ${_m.id}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.muted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _m.judul,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontJudul,
                        fontSize: 21,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              if (selesai)
                const StatusChip.sukses('Selesai', icon: Icons.check_circle)
              else
                const StatusChip('Sedang Dipelajari', icon: Icons.auto_stories),
              if (_skor != null)
                StatusChip(
                  'Skor terbaik $_skor',
                  icon: Icons.emoji_events_outlined,
                  warna: AppColors.kuningTua,
                  latar: AppColors.kuningMuda,
                ),
            ],
          ),
          if (_totalBagian > 0) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: persen,
                      minHeight: 8,
                      backgroundColor: Colors.white,
                      color: _warna,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  _selesaiMembaca
                      ? 'Bacaan selesai'
                      : 'Bagian ${_bagianDibaca + 1}/$_totalBagian',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  List<Widget> _isi() {
    final m = _m;

    // Materi lama yang belum punya bagian: tampilan sederhana.
    if (m.bagian.isEmpty) {
      return [
        _KartuBagian(judul: 'Penjelasan', isi: m.penjelasan),
        const SizedBox(height: 12),
        _KartuBagian(judul: 'Contoh Kasus', isi: m.contoh, sorot: true),
        const SizedBox(height: 12),
        if (m.latihan.isNotEmpty)
          _KartuBagian(judul: 'Latihan Singkat', isi: m.latihan),
      ];
    }

    final tampil = _selesaiMembaca ? _totalBagian : _bagianDibaca + 1;

    return [
      if (m.tujuan.isNotEmpty) ...[
        _KartuBagian(
          ikon: Icons.flag_outlined,
          judul: 'Tujuan pembelajaran',
          isi: 'Setelah mempelajari materi ini, kamu mampu:\n${_poin(m.tujuan)}',
          latar: AppColors.tint,
          garis: AppColors.tintBorder,
        ),
        const SizedBox(height: 12),
      ],
      for (var i = 0; i < tampil; i++) ...[
        _KartuBagian(
          key: _kunciUntuk(i),
          nomor: i + 1,
          judul: m.bagian[i].judul,
          isi: m.bagian[i].isi,
          sorot: m.bagian[i].sorot,
          warna: _warna,
        ),
        if (i == _bagianDibaca && !_selesaiMembaca)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: FilledButton.icon(
              onPressed: _sisaDetik == 0 ? _lanjutBagian : null,
              icon: Icon(
                _sisaDetik == 0 ? Icons.check_circle_outline : Icons.hourglass_top,
              ),
              label: Text(
                _sisaDetik > 0
                    ? 'Baca dulu ya... $_sisaDetik'
                    : (i == _totalBagian - 1
                        ? 'Selesai membaca'
                        : 'Sudah paham, lanjut'),
              ),
            ),
          ),
        const SizedBox(height: 12),
      ],
    ];
  }

  List<Widget> _penutup(List<Soal>? soalQuiz, bool selesai) {
    final m = _m;
    final cek = bankCekCepat[m.id];

    return [
      if (m.bagian.isNotEmpty && _selesaiMembaca) ...[
        SizedBox(key: _kunciUntuk(_totalBagian), height: 1),
        if (m.ringkasan.isNotEmpty) ...[
          _KartuBagian(
            ikon: Icons.checklist,
            judul: 'Ringkasan',
            isi: _poin(m.ringkasan),
            latar: AppColors.tint,
            garis: AppColors.tintBorder,
          ),
          const SizedBox(height: 12),
        ],
        if (m.latihan.isNotEmpty) ...[
          _KartuBagian(
            ikon: Icons.edit_note,
            judul: 'Latihan Singkat',
            isi: m.latihan,
          ),
          const SizedBox(height: 12),
        ],
        if (cek != null) ...[
          _kartuCekCepat(cek),
          const SizedBox(height: 12),
        ],
      ] else if (m.bagian.isNotEmpty) ...[
        const SizedBox(height: 4),
        const Text(
          'Selesaikan bacaan untuk membuka Cek Cepat dan Quiz.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.muted),
        ),
        const SizedBox(height: 12),
      ],
      _kartuQuiz(soalQuiz, selesai),
    ];
  }

  Widget _kartuCekCepat(List<CekSoal> cek) {
    return SurfaceCard(
      color: AppColors.tint,
      borderColor: AppColors.tintBorder,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Karakter(Ekspresi.berpikir, tinggi: 64),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Cek Cepat',
                      style: TextStyle(
                        fontFamily: AppTheme.fontJudul,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${cek.length} soal singkat untuk memastikan kamu paham. '
                      'Semuanya harus terjawab benar untuk membuka quiz. '
                      'Boleh diulang.',
                      style: const TextStyle(
                        color: AppColors.muted,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (_sudahBaca) ...[
            const Align(
              alignment: Alignment.centerLeft,
              child: StatusChip.sukses('Cek Cepat lulus', icon: Icons.check_circle),
            ),
            const SizedBox(height: 10),
          ],
          FilledButton(
            onPressed: () => _mulaiCekCepat(cek),
            child: Text(_sudahBaca ? 'Ulangi Cek Cepat' : 'Mulai Cek Cepat'),
          ),
        ],
      ),
    );
  }

  Widget _kartuQuiz(List<Soal>? soalQuiz, bool selesai) {
    // Materi yang quiz-nya belum dibuat.
    if (soalQuiz == null) {
      return FilledButton(
        onPressed: selesai ? null : _selesaikan,
        child: Text(selesai ? 'Materi sudah selesai' : 'Tandai Selesai'),
      );
    }

    final buka = _bolehQuiz;
    final materiTerakhir = _m.id >= seedMateri.length;

    return KeyedSubtree(
      key: _kunciUntuk(_totalBagian + 1),
      child: SurfaceCard(
        color: buka ? Colors.white : AppColors.terkunci,
        bayangan: buka,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: buka ? AppColors.accent : AppColors.line,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    buka ? Icons.quiz_outlined : Icons.lock_outline,
                    color: buka ? AppColors.primaryDark : AppColors.muted,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Quiz Materi ${_m.id}',
                    style: TextStyle(
                      fontFamily: AppTheme.fontJudul,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: buka ? AppColors.ink : AppColors.muted,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              buka
                  ? 'Quiz berisi ${soalQuiz.length} soal. Nilai minimal '
                      '$nilaiLulusMateri untuk menyelesaikan materi dan membuka '
                      'materi berikutnya.'
                  : 'Quiz terkunci. Selesaikan bacaan dan Cek Cepat dulu '
                      'supaya kamu siap mengerjakannya.',
              style: const TextStyle(color: AppColors.muted, height: 1.4),
            ),
            if (selesai) ...[
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: StatusChip.sukses(
                  materiTerakhir
                      ? 'Materi selesai'
                      : 'Materi selesai, materi berikutnya terbuka',
                  icon: Icons.check_circle,
                ),
              ),
            ],
            const SizedBox(height: 14),
            FilledButton(
              onPressed: buka ? () => _kerjakanQuiz(soalQuiz) : null,
              child: Text(
                selesai ? 'Ulangi Quiz Materi' : 'Kerjakan Quiz Materi',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Satu kotak berjudul. [sorot] memberi warna kuning (contoh kasus),
// [nomor] atau [ikon] menjadi penanda di depan judul.
class _KartuBagian extends StatelessWidget {
  final int? nomor;
  final IconData? ikon;
  final String judul;
  final String isi;
  final bool sorot;
  final Color? warna;
  final Color? latar;
  final Color? garis;

  const _KartuBagian({
    super.key,
    this.nomor,
    this.ikon,
    required this.judul,
    required this.isi,
    this.sorot = false,
    this.warna,
    this.latar,
    this.garis,
  });

  Widget _penanda() {
    if (sorot) {
      return Container(
        width: 30,
        height: 30,
        decoration: const BoxDecoration(
          color: AppColors.accent,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.lightbulb_outline,
          size: 18,
          color: AppColors.primaryDark,
        ),
      );
    }
    if (ikon != null) {
      return Icon(ikon, color: AppColors.primary);
    }
    if (nomor != null) {
      return Container(
        width: 30,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: warna ?? AppColors.primary,
          shape: BoxShape.circle,
        ),
        child: Text(
          '$nomor',
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 13,
            color: Colors.white,
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    final adaPenanda = sorot || ikon != null || nomor != null;

    return SurfaceCard(
      color: latar ?? (sorot ? AppColors.kuningMuda : Colors.white),
      borderColor: garis ?? (sorot ? AppColors.kuningBorder : AppColors.line),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (adaPenanda) ...[
                _penanda(),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: Text(
                  judul,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            isi,
            style: const TextStyle(height: 1.55, color: AppColors.ink),
          ),
        ],
      ),
    );
  }
}
