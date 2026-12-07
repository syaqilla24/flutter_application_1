import 'package:shared_preferences/shared_preferences.dart';

import '../models/materi.dart';
import 'seed_data.dart';

class MateriStorage {
  MateriStorage._();

  static String _key(int id) => 'materi_status_$id';
  static String _keySkor(int id) => 'materi_skor_$id';
  static String _keyBagian(int id) => 'materi_bagian_$id';
  static String _keyBaca(int id) => 'materi_baca_$id';

  // Isi materi dari seed, status dari penyimpanan
  static Future<List<Materi>> getMateri() async {
    final prefs = await SharedPreferences.getInstance();
    return [
      for (final m in seedMateri)
        m.copyWith(status: prefs.getInt(_key(m.id)) ?? statusBelum),
    ];
  }

  static Future<void> setStatusMateri(int id, int status) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_key(id), status);
  }

  /// Skor quiz terbaik untuk satu materi, atau null kalau belum pernah.
  static Future<int?> getSkor(int id) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keySkor(id));
  }

  /// Simpan skor hanya kalau lebih tinggi dari skor terbaik sebelumnya.
  static Future<void> simpanSkor(int id, int skor) async {
    final prefs = await SharedPreferences.getInstance();
    final lama = prefs.getInt(_keySkor(id));
    if (lama == null || skor > lama) {
      await prefs.setInt(_keySkor(id), skor);
    }
  }

  /// Jumlah bagian materi yang sudah dikonfirmasi dibaca siswa.
  static Future<int> getBagianDibaca(int id) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyBagian(id)) ?? 0;
  }

  /// Simpan jumlah bagian yang sudah dibaca (tidak pernah turun).
  static Future<void> setBagianDibaca(int id, int jumlah) async {
    final prefs = await SharedPreferences.getInstance();
    final lama = prefs.getInt(_keyBagian(id)) ?? 0;
    if (jumlah > lama) {
      await prefs.setInt(_keyBagian(id), jumlah);
    }
  }

  /// True kalau siswa sudah membaca semua bagian dan lulus Cek Cepat,
  /// sehingga quiz materi boleh dikerjakan.
  static Future<bool> getSudahBaca(int id) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyBaca(id)) ?? false;
  }

  static Future<void> setSudahBaca(int id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyBaca(id), true);
  }
}
