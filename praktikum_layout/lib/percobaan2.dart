import 'package:flutter/material.dart';

class Percobaan2Page extends StatefulWidget {
  const Percobaan2Page({super.key});

  @override
  State<Percobaan2Page> createState() => _Percobaan2PageState();
}

class _Percobaan2PageState extends State<Percobaan2Page> {
  int _indeks = 0;

  static const _judul = ['Beranda', 'Favorit', 'Profil'];
  static const _ikon = [Icons.home, Icons.star, Icons.person];

  void _pilih(int i) => setState(() => _indeks = i);

  @override
  Widget build(BuildContext context) {
    // Langkah 1 Ukur: ambil lebar window[cite: 23]
    final lebar = MediaQuery.sizeOf(context).width;

    // Langkah 3 Abstraksi: konten ditulis sekali[cite: 23]
    final konten = Center(
      child: Text(
        'Halaman ${_judul[_indeks]}',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );

    // Langkah 2 Buat cabang: breakpoint 600 dp[cite: 23]
    if (lebar < 600) {
      return Scaffold(
        appBar: AppBar(title: const Text('Adaptive Layout')),
        body: konten,
        bottomNavigationBar: NavigationBar(
          selectedIndex: _indeks,
          onDestinationSelected: _pilih,
          destinations: [
            for (var i = 0; i < _judul.length; i++)
              NavigationDestination(
                icon: Icon(_ikon[i]),
                label: _judul[i],
              ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Adaptive Layout')),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _indeks,
            onDestinationSelected: _pilih,
            labelType: NavigationRailLabelType.all,
            destinations: [
              for (var i = 0; i < _judul.length; i++)
                NavigationRailDestination(
                  icon: Icon(_ikon[i]),
                  label: Text(_judul[i]),
                ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(child: konten),
        ],
      ),
    );
  }
}