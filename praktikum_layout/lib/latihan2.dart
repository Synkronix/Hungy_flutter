import 'package:flutter/material.dart';


class ItemKatalog {
  final String id;
  final String judul;
  final String kategori;
  final String deskripsi;
  final IconData ikon;
  final Color warna;

  const ItemKatalog({
    required this.id,
    required this.judul,
    required this.kategori,
    required this.deskripsi,
    required this.ikon,
    required this.warna,
  });
}

const List<ItemKatalog> daftarKatalog = [
  ItemKatalog(
    id: '1',
    judul: 'Clean Code',
    kategori: 'Rekayasa Perangkat Lunak',
    deskripsi:
        'Panduan praktis menulis kode yang bersih, mudah dibaca, dan mudah dipelihara oleh tim pengembang perangkat lunak.',
    ikon: Icons.code,
    warna: Colors.blue,
  ),
  ItemKatalog(
    id: '2',
    judul: 'Flutter in Action',
    kategori: 'Pemrograman Mobile',
    deskripsi:
        'Membahas arsitektur widget, state management, animasi, serta pembangunan antarmuka responsif dan adaptif menggunakan Dart dan Flutter.',
    ikon: Icons.phone_android,
    warna: Colors.cyan,
  ),
  ItemKatalog(
    id: '3',
    judul: 'Designing Data-Intensive Applications',
    kategori: 'Sistem Terdistribusi',
    deskripsi:
        'Mengupas arsitektur basis data modern, replikasi, partisi, dan pemrosesan aliran data berskala besar secara andal.',
    ikon: Icons.storage,
    warna: Colors.indigo,
  ),
  ItemKatalog(
    id: '4',
    judul: 'The Design of Everyday Things',
    kategori: 'UI/UX Design',
    deskripsi:
        'Konsep fundamental interaksi manusia dan desain produk agar antarmuka terasa intuitif dan nyaman digunakan.',
    ikon: Icons.design_services,
    warna: Colors.orange,
  ),
  ItemKatalog(
    id: '5',
    judul: 'Introduction to Algorithms',
    kategori: 'Ilmu Komputer',
    deskripsi:
        'Referensi komprehensif mengenai struktur data, analisis kompleksitas waktu, pemrograman dinamis, dan algoritma graf.',
    ikon: Icons.account_tree,
    warna: Colors.teal,
  ),
  ItemKatalog(
    id: '6',
    judul: 'Refactoring',
    kategori: 'Arsitektur Kode',
    deskripsi:
        'Teknik sistematis memperbaiki struktur internal kode yang sudah ada tanpa mengubah perilaku eksternal aplikasi.',
    ikon: Icons.build_circle,
    warna: Colors.purple,
  ),
  ItemKatalog(
    id: '7',
    judul: 'Computer Networking: A Top-Down Approach',
    kategori: 'Jaringan Komputer',
    deskripsi:
        'Penjelasan protokol jaringan mulai dari lapisan aplikasi (HTTP, DNS) hingga lapisan transport dan jaringan.',
    ikon: Icons.lan,
    warna: Colors.green,
  ),
  ItemKatalog(
    id: '8',
    judul: 'Pragmatic Programmer',
    kategori: 'Pengembangan Karier IT',
    deskripsi:
        'Kumpulan prinsip dan kebiasaan terbaik untuk menjadi programmer yang adaptif, efektif, dan solutif dalam menghadapi masalah nyata.',
    ikon: Icons.lightbulb,
    warna: Colors.amber,
  ),
];

enum UkuranLayar { kecil, sedang, besar }

UkuranLayar ukuranDari(double lebar) => switch (lebar) {
      < 600 => UkuranLayar.kecil,
      < 900 => UkuranLayar.sedang,
      _ => UkuranLayar.besar,
    };

class KatalogApp extends StatelessWidget {
  const KatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Katalog Buku Adaptif',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _indeksNavigasi = 0;

  // Menyimpan item terpilih di state agar tidak hilang saat ukuran layar berubah
  ItemKatalog _itemTerpilih = daftarKatalog.first;

  static const List<String> _judulMenu = ['Katalog', 'Tentang'];
  static const List<IconData> _ikonMenu = [Icons.menu_book, Icons.info_outline];

  void _pilihMenu(int indeks) {
    setState(() => _indeksNavigasi = indeks);
  }

  void _onPilihItem(ItemKatalog item, UkuranLayar ukuran) {
    setState(() {
      _itemTerpilih = item;
    });

    // Untuk layar kecil (< 600 dp) dan sedang (600-899 dp), pindah ke halaman detail
    if (ukuran != UkuranLayar.besar) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => HalamanDetail(item: item),
        ),
      );
    }
  }

  Widget _bangunKontenUtama(UkuranLayar ukuran) {
    if (_indeksNavigasi == 1) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Aplikasi Katalog Buku Adaptif\nPraktikum Pemrograman Perangkat Bergerak',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
        ),
      );
    }

    return switch (ukuran) {
      // < 600 dp: ListView 1 kolom
      UkuranLayar.kecil => DaftarItem(
          items: daftarKatalog,
          itemTerpilih: _itemTerpilih,
          jumlahKolom: 1,
          onPilihItem: (item) => _onPilihItem(item, ukuran),
        ),

      // 600 - 899 dp: GridView 2 kolom
      UkuranLayar.sedang => DaftarItem(
          items: daftarKatalog,
          itemTerpilih: _itemTerpilih,
          jumlahKolom: 2,
          onPilihItem: (item) => _onPilihItem(item, ukuran),
        ),

      // >= 900 dp: Daftar di kiri (320 dp), detail di kanan (Expanded)
      UkuranLayar.besar => Row(
          children: [
            SizedBox(
              width: 320,
              child: DaftarItem(
                items: daftarKatalog,
                itemTerpilih: _itemTerpilih,
                jumlahKolom: 1,
                onPilihItem: (item) => _onPilihItem(item, ukuran),
              ),
            ),
            const VerticalDivider(width: 1),
            Expanded(
              child: DetailItem(item: _itemTerpilih),
            ),
          ],
        ),
    };
  }

  @override
  Widget build(BuildContext context) {
    // Langkah 1 (Ukur): mengambil lebar window saat ini
    final lebar = MediaQuery.sizeOf(context).width;
    final ukuran = ukuranDari(lebar);

    // Langkah 3 (Abstraksi): konten utama ditulis terpisah dan dipakai ulang
    final konten = _bangunKontenUtama(ukuran);

    // Langkah 2 (Buat Cabang): navigasi berbeda berdasarkan breakpoint 600 dp
    if (ukuran == UkuranLayar.kecil) {
      return Scaffold(
        appBar: AppBar(title: Text(_judulMenu[_indeksNavigasi])),
        body: konten,
        bottomNavigationBar: NavigationBar(
          selectedIndex: _indeksNavigasi,
          onDestinationSelected: _pilihMenu,
          destinations: [
            for (var i = 0; i < _judulMenu.length; i++)
              NavigationDestination(
                icon: Icon(_ikonMenu[i]),
                label: _judulMenu[i],
              ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(_judulMenu[_indeksNavigasi])),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _indeksNavigasi,
            onDestinationSelected: _pilihMenu,
            labelType: NavigationRailLabelType.all,
            destinations: [
              for (var i = 0; i < _judulMenu.length; i++)
                NavigationRailDestination(
                  icon: Icon(_ikonMenu[i]),
                  label: Text(_judulMenu[i]),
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

class DaftarItem extends StatelessWidget {
  final List<ItemKatalog> items;
  final ItemKatalog itemTerpilih;
  final int jumlahKolom;
  final ValueChanged<ItemKatalog> onPilihItem;

  const DaftarItem({
    super.key,
    required this.items,
    required this.itemTerpilih,
    required this.jumlahKolom,
    required this.onPilihItem,
  });

  @override
  Widget build(BuildContext context) {
    // Tampilan ListView (1 kolom) untuk layar kecil (< 600 dp) dan panel kiri (>= 900 dp)
    if (jumlahKolom == 1) {
      return ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          final isSelected = item.id == itemTerpilih.id;

          return Card(
            elevation: isSelected ? 2 : 0.5,
            color: isSelected
                ? Theme.of(context).colorScheme.primaryContainer
                : null,
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: item.warna.withValues(alpha: 0.2),
                child: Icon(item.ikon, color: item.warna),
              ),
              title: Text(
                item.judul,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                item.deskripsi,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () => onPilihItem(item),
            ),
          );
        },
      );
    }

    // Tampilan GridView 2 kolom untuk layar sedang (600 - 899 dp)
    return GridView.count(
      crossAxisCount: jumlahKolom,
      padding: const EdgeInsets.all(12),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.4,
      children: [
        for (final item in items)
          InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => onPilihItem(item),
            child: Card(
              elevation: item.id == itemTerpilih.id ? 3 : 1,
              color: item.id == itemTerpilih.id
                  ? Theme.of(context).colorScheme.primaryContainer
                  : null,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      backgroundColor: item.warna.withValues(alpha: 0.2),
                      child: Icon(item.ikon, color: item.warna),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      item.judul,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Expanded(
                      child: Text(
                        item.deskripsi,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[700],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// ============================================================================
// 5. WIDGET ABSTRAKSI: DETAIL ITEM (DIPAKAI DI HALAMAN DETAIL & SPLIT VIEW)
// ============================================================================
class DetailItem extends StatelessWidget {
  final ItemKatalog item;

  const DetailItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 180,
            decoration: BoxDecoration(
              color: item.warna.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              item.ikon,
              size: 80,
              color: item.warna,
            ),
          ),
          const SizedBox(height: 20),
          Chip(
            label: Text(item.kategori),
            backgroundColor: item.warna.withValues(alpha: 0.15),
          ),
          const SizedBox(height: 12),
          Text(
            item.judul,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),
          Text(
            item.deskripsi,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  height: 1.5,
                ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// 6. HALAMAN DETAIL KHUSUS LAYAR KECIL & SEDANG (< 900 DP)
// ============================================================================
class HalamanDetail extends StatelessWidget {
  final ItemKatalog item;

  const HalamanDetail({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.judul)),
      body: DetailItem(item: item),
    );
  }
}