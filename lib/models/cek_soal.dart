/// Satu soal Cek Cepat (latihan singkat di akhir materi, tanpa nilai).
class CekSoal {
  final String pertanyaan;
  final List<String> pilihan;

  /// Indeks pilihan yang benar (mulai dari 0).
  final int jawaban;

  /// Judul bagian materi yang perlu dibaca ulang kalau jawabannya salah.
  final String bagian;

  /// Penjelasan yang ditampilkan setelah siswa menjawab benar.
  final String pembahasan;

  const CekSoal(
    this.pertanyaan,
    this.pilihan,
    this.jawaban, {
    required this.bagian,
    this.pembahasan = '',
  });
}
