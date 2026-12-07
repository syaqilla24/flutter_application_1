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

  // Tambahan untuk tampilan baru
  static const successDark = Color(0xFF1E8F61);
  static const successBg = Color(0xFFE0F6EC);
  static const danger = Color(0xFFD64545);
  static const dangerBg = Color(0xFFFDE8E8);
  static const kuningMuda = Color(0xFFFFF6E0);
  static const kuningBorder = Color(0xFFFFE2A6);
  static const kuningTua = Color(0xFF9A6A00);
  static const terkunci = Color(0xFFF1EFF6);
  static const latarLuar = Color(0xFFEAE4F8);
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
