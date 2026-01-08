import 'package:flutter/material.dart';
import 'package:management_umkm_app/pages/dashboard_page.dart';
import 'package:management_umkm_app/pages/login_page.dart';
import 'package:management_umkm_app/pages/user/profile_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const DashboardPage(),
      routes: {
        '/login': (context) => LoginPage(),
        '/profile': (context) => const ProfilePage(),
        '/dash': (context) => const DashboardPage(),
      },
    );
  }
}
