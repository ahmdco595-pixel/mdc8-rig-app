import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const RigManagementApp());
}

class RigManagementApp extends StatelessWidget {
  const RigManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MDC 8 Rig Management',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      // اتجاه الكتابة من اليمين لليسار للتطبيق كله
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child!,
      ),
      home: const RigLoginScreen(),
    );
  }
}
