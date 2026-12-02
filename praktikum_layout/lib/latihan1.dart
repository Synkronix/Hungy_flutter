import 'package:flutter/material.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Latihan 1 - Layout',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const PostinganScreen(),
    );
  }
}

class PostinganScreen extends StatelessWidget {
  const PostinganScreen({super.key});

  // URL gambar pemandangan alam (dapat diganti dengan Image.asset jika memakai aset lokal)
  static const String _urlGambar =
      'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=800&q=80';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Gambar Utama di Bagian Atas
              Image.network(
                _urlGambar,
                width: double.infinity,
                height: 230,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: double.infinity,
                  height: 230,
                  color: Colors.green.shade200,
                  child: const Icon(Icons.landscape, size: 64, color: Colors.white),
                ),
              ),

              const SizedBox(height: 24),

              // 2. Baris Profil Pengguna (Avatar + Nama & Kategori)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 24,
                      backgroundImage: NetworkImage(_urlGambar),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'omar elwakil',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Nature',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              const Divider(height: 1, thickness: 1),

              // 3. Baris Ikon Aksi (Like, Comment, Share)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Icon(Icons.favorite, color: Colors.grey),
                    Icon(Icons.comment, color: Colors.grey),
                    Icon(Icons.share, color: Colors.grey),
                  ],
                ),
              ),

              const Divider(height: 1, thickness: 1),
              const SizedBox(height: 12),

              // 4. Informasi Jumlah Faved dan Comments
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.favorite, size: 16, color: Colors.grey),
                        SizedBox(width: 12),
                        Text(
                          '5 faved',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.comment, size: 16, color: Colors.grey),
                        SizedBox(width: 12),
                        Text(
                          '4 comments',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}