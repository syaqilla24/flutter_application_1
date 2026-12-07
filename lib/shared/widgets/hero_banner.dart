import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import 'karakter.dart';

/// Banner ungu dengan judul, keterangan, dan karakter di sisi kanan.
class HeroBanner extends StatelessWidget {
  final String atas;
  final String judul;
  final Ekspresi ekspresi;
  final Widget? bawah;

  const HeroBanner({
    super.key,
    required this.atas,
    required this.judul,
    this.ekspresi = Ekspresi.senang,
    this.bawah,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 8, 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF5B3BC4), Color(0xFF7D5BE6)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x4D44299D),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    atas,
                    style: const TextStyle(
                      color: Color(0xCCFFFFFF),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    judul,
                    style: const TextStyle(
                      fontFamily: AppTheme.fontJudul,
                      fontSize: 21,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      height: 1.25,
                    ),
                  ),
                  if (bawah != null) ...[
                    const SizedBox(height: 12),
                    bawah!,
                  ],
                ],
              ),
            ),
          ),
          Karakter(ekspresi, tinggi: 120),
        ],
      ),
    );
  }
}
