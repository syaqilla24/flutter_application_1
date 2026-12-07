import 'package:flutter/material.dart';

import '../brief/brief_page.dart';
import '../dashboard/dashboard_page.dart';
import '../materi/materi_page.dart';
import '../progress/progress_page.dart';
import '../riwayat/riwayat_page.dart';

/// Kerangka utama: halaman aktif + bottom navigation bar (5 menu).
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _gantiTab(int i) => setState(() => _index = i);

  List<Widget> get _pages => [
        DashboardPage(onGantiTab: _gantiTab),
        const MateriPage(),
        const BriefPage(),
        const RiwayatPage(),
        const ProgressPage(),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _pages[_index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _gantiTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Materi',
          ),
          NavigationDestination(
            icon: Icon(Icons.description_outlined),
            selectedIcon: Icon(Icons.description),
            label: 'Brief',
          ),
          NavigationDestination(
            icon: Icon(Icons.history),
            label: 'Riwayat',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights),
            label: 'Progress',
          ),
        ],
      ),
    );
  }
}
