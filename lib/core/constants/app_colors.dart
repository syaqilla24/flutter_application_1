import 'package:flutter/material.dart';

/// Warna dasar BriefUp, diambil dari logo (ungu dan kuning).
///
/// Nama-nama lama (ink, paper, line, muted, tint, tintBorder, success)
/// sengaja dipertahankan supaya halaman yang sudah ada tidak perlu diubah.
class AppColors {
  AppColors._();

  // Warna identitas
  static const primary = Color(0xFF6B46D8); // ungu utama
  static const primaryDark = Color(0xFF44299D); // ungu tua
  static const accent = Color(0xFFFDBF53); // kuning aksen
  static const cream = Color(0xFFFEF7F1); // krem kertas

  // Nama lama, nilainya disesuaikan dengan identitas baru
  static const ink = Color(0xFF44299D); // teks dan tombol utama
  static const paper = Color(0xFFF7F4FF); // latar halaman
  static const line = Color(0xFFE4DCF7);
  static const muted = Color(0xFF7A709E);
  static const tint = Color(0xFFEFE9FF);
  static const tintBorder = Color(0xFFD9CCF7);
  static const success = Color(0xFF2FB47C);
}

/// Enam warna untuk enam materi (seperti palet warna pada desain).
const materiColors = [
  Color(0xFFE8563F),
  Color(0xFFF2A93B),
  Color(0xFF3DAA7D),
  Color(0xFF2F80D1),
  Color(0xFF7B5CD6),
  Color(0xFFD65C9C),
];
