import 'package:flutter/material.dart';

import 'core/constants/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'features/shell/main_shell.dart';
import 'features/splash/splash_page.dart';

class BriefUpApp extends StatelessWidget {
  const BriefUpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BriefUp',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      builder: (context, child) => ColoredBox(
        color: AppColors.latarLuar,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: child,
          ),
        ),
      ),
      home: const SplashPage(next: MainShell()),
    );
  }
}