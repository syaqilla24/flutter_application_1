import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

/// Layar pembuka: logo, tagline, dan latar warna identitas BriefUp.
/// Setelah [durasi], otomatis pindah ke [next]. Ketuk layar untuk melewati.
class SplashPage extends StatefulWidget {
  final Widget next;
  final Duration durasi;

  const SplashPage({
    super.key,
    required this.next,
    this.durasi = const Duration(milliseconds: 2800),
  });

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  static const _tagline = 'Turn Ideas Into Creative Briefs';

  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: widget.durasi,
  )..forward();

  late final Animation<double> _logoSkala = Tween<double>(begin: 0.7, end: 1)
      .animate(CurvedAnimation(
    parent: _anim,
    curve: const Interval(0, 0.3, curve: Curves.easeOutBack),
  ));
  late final Animation<double> _logoMuncul = CurvedAnimation(
    parent: _anim,
    curve: const Interval(0, 0.25, curve: Curves.easeOut),
  );
  late final Animation<double> _taglineMuncul = CurvedAnimation(
    parent: _anim,
    curve: const Interval(0.3, 0.55, curve: Curves.easeOut),
  );

  Timer? _timer;
  bool _sudahPindah = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.durasi, _lanjut);
  }

  void _lanjut() {
    if (_sudahPindah || !mounted) return;
    _sudahPindah = true;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, __, ___) => widget.next,
        transitionsBuilder: (_, animasi, __, child) =>
            FadeTransition(opacity: animasi, child: child),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lebar = MediaQuery.of(context).size.width;
    final ukuranLogo = lebar * 0.72 > 340 ? 340.0 : lebar * 0.72;

    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _lanjut,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF2A1A6E), Color(0xFF4A2FB0), Color(0xFF6B46D8)],
            ),
          ),
          child: Stack(
            children: [
              // Hiasan lingkaran
              const Positioned(
                top: -70,
                left: -60,
                child: _Lingkaran(ukuran: 220, warna: Color(0x33FDBF53)),
              ),
              const Positioned(
                bottom: -90,
                right: -70,
                child: _Lingkaran(ukuran: 280, warna: Color(0x1FFFFFFF)),
              ),
              const Positioned(
                top: 140,
                right: 36,
                child: _Lingkaran(ukuran: 18, warna: Color(0x66FDBF53)),
              ),
              const Positioned(
                bottom: 170,
                left: 40,
                child: _Lingkaran(ukuran: 12, warna: Color(0x55FFFFFF)),
              ),
              SafeArea(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FadeTransition(
                        opacity: _logoMuncul,
                        child: ScaleTransition(
                          scale: _logoSkala,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Cahaya lembut agar logo ungu tidak menyatu dengan latar
                              Container(
                                width: ukuranLogo * 1.25,
                                height: ukuranLogo * 1.25,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      Color(0x66B79CFF),
                                      Color(0x00B79CFF),
                                    ],
                                  ),
                                ),
                              ),
                              Image.asset(
                                'assets/images/logo_briefup.png',
                                width: ukuranLogo,
                                fit: BoxFit.contain,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      FadeTransition(
                        opacity: _taglineMuncul,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.3),
                            end: Offset.zero,
                          ).animate(_taglineMuncul),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 32),
                            child: Text(
                              _tagline,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Fredoka',
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.3,
                                color: AppColors.cream,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 36),
                      // Garis kemajuan pemuatan
                      AnimatedBuilder(
                        animation: _anim,
                        builder: (context, _) => SizedBox(
                          width: 120,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: _anim.value,
                              minHeight: 6,
                              backgroundColor: const Color(0x33FFFFFF),
                              color: AppColors.accent,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Lingkaran extends StatelessWidget {
  final double ukuran;
  final Color warna;

  const _Lingkaran({required this.ukuran, required this.warna});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ukuran,
      height: ukuran,
      decoration: BoxDecoration(color: warna, shape: BoxShape.circle),
    );
  }
}
