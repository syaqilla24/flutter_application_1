import 'dart:math';

import '../models/soal.dart';
import 'quiz/quiz_gabungan.dart';
import 'quiz_data.dart';

/// Kunci penyimpanan skor Quiz Final. Id materi dimulai dari 1, jadi 0 aman.
const idQuizFinal = 0;

const jumlahSoalAcak = 40;

/// Menyusun 50 soal: 40 diambil merata dari bank soal tiap materi,
/// ditambah semua soal gabungan.
List<Soal> susunSoalFinal() {
  final acak = Random();
  final bank = [
    for (final daftar in bankSoalMateri.values) List.of(daftar)..shuffle(acak),
  ]..shuffle(acak);

  final terpilih = <Soal>[];
  var putaran = 0;
  // Ambil satu soal per materi secara bergiliran sampai terkumpul 40.
  while (terpilih.length < jumlahSoalAcak &&
      bank.any((d) => putaran < d.length)) {
    for (final daftar in bank) {
      if (putaran < daftar.length && terpilih.length < jumlahSoalAcak) {
        terpilih.add(daftar[putaran]);
      }
    }
    putaran++;
  }

  return [...terpilih, ...quizGabungan];
}
