import '../core/constants/aturan_belajar.dart';
import '../models/materi.dart';

/// Materi pertama selalu terbuka. Materi berikutnya terbuka setelah materi
/// sebelumnya selesai (artinya quiz-nya sudah lulus).
bool materiTerbuka(List<Materi> daftar, int index) {
  if (modeUjiCoba) return true;
  return index == 0 || daftar[index - 1].selesai;
}
