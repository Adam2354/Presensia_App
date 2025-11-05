import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildPage('Presensi Tepat, Kinerja Lebih Optimal', Icons.access_time),
      _buildPage('Data Presensi Tersinkronisasi Aman', Icons.cloud),
      _buildPage('Mendukung Pertumbuhan Bisnis', Icons.bar_chart),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Expanded(
            child: PageView(
              children: pages,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              TextButton(onPressed: () => Navigator.pushReplacementNamed(context, '/login'), child: const Text('Lewati')),
              ElevatedButton(onPressed: () => Navigator.pushReplacementNamed(context, '/login'), child: const Text('Lanjut')),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _buildPage(String title, IconData icon) {
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 130, color: Colors.blue),
        const SizedBox(height: 20),
        Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 36.0),
          child: Text('Deskripsi singkat fitur di sini.', textAlign: TextAlign.center),
        ),
      ]),
    );
  }
}