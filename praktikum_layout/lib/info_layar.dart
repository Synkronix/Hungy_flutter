import 'package:flutter/material.dart';

class InfoLayar extends StatelessWidget {
  const InfoLayar({super.key});

  @override
  Widget build(BuildContext context) {
    // Mengambil ukuran window aplikasi
    final ukuran = MediaQuery.sizeOf(context);

    return Center(
      child: Text(
        'Lebar: ${ukuran.width.toStringAsFixed(0)} dp\n'
        'Tinggi: ${ukuran.height.toStringAsFixed(0)} dp',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );
  }
}