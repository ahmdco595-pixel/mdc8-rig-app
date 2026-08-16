import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'maintenance_screen.dart';
import 'crew_screen.dart';
import 'alerts_screen.dart';
import 'reports_screen.dart';

/// الهيكل الرئيسي للتطبيق بعد تسجيل الدخول — شريط تنقل سفلي
/// بيبدّل بين الشاشات الخمسة الأساسية.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  final _screens = const [
    DashboardScreen(),
    MaintenanceScreen(),
    CrewScreen(),
    AlertsScreen(),
    ReportsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.build_rounded), label: 'الصيانة'),
          BottomNavigationBarItem(icon: Icon(Icons.groups_rounded), label: 'الطاقم'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_rounded), label: 'التنبيهات'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart_rounded), label: 'التقارير'),
        ],
      ),
    );
  }
}
