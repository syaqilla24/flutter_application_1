import 'package:flutter/material.dart';

enum Ekspresi { senang, berpikir, semangat }

/// Karakter maskot BriefUp. Kalau gambarnya belum ada di assets, tempatnya
/// dibiarkan kosong supaya aplikasi tidak error.
class Karakter extends StatelessWidget {
  final Ekspresi ekspresi;
  final double tinggi;

  const Karakter(this.ekspresi, {super.key, this.tinggi = 120});

  String get _berkas {
    switch (ekspresi) {
      case Ekspresi.senang:
        return 'assets/images/karakter_senang.png';
      case Ekspresi.berpikir:
        return 'assets/images/karakter_berpikir.png';
      case Ekspresi.semangat:
        return 'assets/images/karakter_semangat.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      _berkas,
      height: tinggi,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) =>
          SizedBox(height: tinggi, width: tinggi),
    );
  }
}
