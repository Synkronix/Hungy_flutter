import 'package:flutter/material.dart';

class Percobaan3Page extends StatefulWidget {
  const Percobaan3Page({super.key});

  @override
  State<Percobaan3Page> createState() => _Percobaan3PageState();
}

class _Percobaan3PageState extends State<Percobaan3Page> {
  int _indeks = 0;

  static const _judul = ['Beranda', 'Favorit', 'Profil'];
  static const _ikon = [Icons.home, Icons.star, Icons.person];

  void _pilih(int i) => setState(() => _indeks = i);

  @override
  Widget build(BuildContext context) {
    final lebar = MediaQuery.sizeOf(context).width;

    // Konten diganti menjadi const GaleriAdaptif() sesuai instruksi Percobaan 3[cite: 24]
    const konten = GaleriAdaptif();

    if (lebar < 600) {
      return Scaffold(
        appBar: AppBar(title: const Text('Grid Adaptif')),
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
      appBar: AppBar(title: const Text('Grid Adaptif')),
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
          const Expanded(child: konten),
        ],
      ),
    );
  }
}

class GaleriAdaptif extends StatelessWidget {
  const GaleriAdaptif({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // constraints.maxWidth = lebar yang tersedia untuk widget ini[cite: 24]
        final kolom = switch (constraints.maxWidth) {
          < 600 => 1,
          < 900 => 2,
          _ => 4,
        };

        return GridView.count(
          crossAxisCount: kolom,
          padding: const EdgeInsets.all(12),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 3 / 2,
          children: [
            for (var i = 1; i <= 12; i++)
              Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.primaries[i % Colors.primaries.length].shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text('Item $i'),
              ),
          ],
        );
      },
    );
  }
}