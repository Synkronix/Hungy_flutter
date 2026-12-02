import 'package:flutter/material.dart';
import 'info_layar.dart';
import 'percobaan2.dart';
import 'percobaan3.dart';
import 'latihan1.dart';
import 'latihan2.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum Layout',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const MenuLatihan(),
    );
  }
}

class MenuLatihan extends StatelessWidget {
  const MenuLatihan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modul 9 - Adaptive Layout')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Percobaan 1: InfoLayar ditampilkan sebagai body Scaffold[cite: 21]
              FilledButton.tonal(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Scaffold(
                      appBar: AppBar(title: const Text('Percobaan 1 - Info Layar')),
                      body: const InfoLayar(),
                    ),
                  ),
                ),
                child: const Text('Percobaan 1 (Mengukur Layar)'),
              ),
              const SizedBox(height: 12),
              FilledButton.tonal(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Percobaan2Page()),
                ),
                child: const Text('Percobaan 2 (Navigasi Adaptif)'),
              ),
              const SizedBox(height: 12),
              FilledButton.tonal(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Percobaan3Page()),
                ),
                child: const Text('Percobaan 3 (Grid Adaptif)'),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PostinganScreen()),
                ),
                child: const Text('Buka Latihan 1 (Column & Row)'),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HomePage()),
                ),
                child: const Text('Buka Latihan 2 (Katalog Adaptif)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}