import '../models/soal.dart';
import 'quiz/quiz_materi_1.dart';
import 'quiz/quiz_materi_2.dart';
import 'quiz/quiz_materi_3.dart';
import 'quiz/quiz_materi_4.dart';
import 'quiz/quiz_materi_5.dart';
import 'quiz/quiz_materi_6.dart';

/// Nilai minimal lulus. Ubah di sini kalau gurumu punya standar lain.
const nilaiLulusMateri = 70;
const nilaiLulusFinal = 75;

/// Bank soal quiz tiap materi (kunci = id materi).
/// Materi yang belum punya quiz tidak dimasukkan di sini.
const bankSoalMateri = <int, List<Soal>>{
  1: quizMateri1,
  2: quizMateri2,
  3: quizMateri3,
  4: quizMateri4,
  5: quizMateri5,
  6: quizMateri6,
};
