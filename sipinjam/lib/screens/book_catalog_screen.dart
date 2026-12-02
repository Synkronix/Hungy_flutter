import 'package:flutter/material.dart';
import '../models/book.dart';
import '../models/loan.dart';
import '../models/user.dart';
import '../utils/app_data.dart';
import '../utils/notifier.dart';

class BookCatalogScreen extends StatefulWidget {
  final User user;

  const BookCatalogScreen({super.key, required this.user});

  @override
  State<BookCatalogScreen> createState() => _BookCatalogScreenState();
}

class _BookCatalogScreenState extends State<BookCatalogScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _bannerDismissed = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Loan> get _dueSoonLoans {
    final DateTime now = DateTime.now();
    final DateTime today = DateTime(now.year, now.month, now.day);
    return AppData.activeLoans.where((loan) {
      final DateTime due = DateTime(
        loan.dueDate.year,
        loan.dueDate.month,
        loan.dueDate.day,
      );
      final int diffDays = due.difference(today).inDays;
      return diffDays <= 2;
    }).toList();
  }

  List<Book> get _filteredBooks {
    if (_searchQuery.isEmpty) return AppData.books;
    final String query = _searchQuery.toLowerCase();
    return AppData.books.where((book) {
      return book.title.toLowerCase().contains(query) ||
          book.author.toLowerCase().contains(query);
    }).toList();
  }

  Future<void> _openDetail(Book book) async {
    await Navigator.pushNamed(
      context,
      '/detail',
      arguments: book,
    );
    if (!mounted) return;
    setState(() {});
  }

  Future<void> _openHistory() async {
    await Navigator.pushNamed(context, '/history');
    if (!mounted) return;
    setState(() {});
  }

  Future<void> _confirmLogout() async {
    final bool agreed = await Notifier.showConfirm(
      context,
      'Konfirmasi Logout',
      'Apakah Anda yakin ingin keluar dari aplikasi SiPinjam?',
      confirmText: 'Logout',
    );
    if (!mounted) return;
    if (agreed) {
      AppData.currentUser = null;
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/login',
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final int activeCount = AppData.activeLoans.length;
    final List<Loan> dueSoon = _dueSoonLoans;
    final List<Book> displayedBooks = _filteredBooks;

    return Scaffold(
      appBar: AppBar(
        title: Text('Halo, ${widget.user.nama}'),
        actions: [
          IconButton(
            tooltip: 'Riwayat Peminjaman',
            onPressed: _openHistory,
            icon: Badge(
              label: Text('$activeCount'),
              isLabelVisible: activeCount > 0,
              child: const Icon(Icons.history),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(widget.user.nama),
              accountEmail: Text('NIM: ${widget.user.nim}'),
              currentAccountPicture: const CircleAvatar(
                child: Icon(Icons.person, size: 32),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.history),
              title: const Text('Riwayat Peminjaman'),
              trailing: Chip(label: Text('$activeCount')),
              onTap: () {
                Navigator.pop(context);
                _openHistory();
              },
            ),
            ValueListenableBuilder<ThemeMode>(
              valueListenable: AppData.themeModeNotifier,
              builder: (context, mode, _) {
                final bool isDark = mode == ThemeMode.dark;
                return SwitchListTile(
                  secondary: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
                  title: const Text('Mode Gelap'),
                  value: isDark,
                  onChanged: (value) {
                    AppData.themeModeNotifier.value =
                        value ? ThemeMode.dark : ThemeMode.light;
                  },
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.bug_report_outlined),
              title: const Text('Uji Route Tidak Dikenal'),
              subtitle: const Text('Navigasi ke /tidak-ada'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/tidak-ada');
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                'Logout',
                style: TextStyle(color: Colors.red),
              ),
              onTap: () {
                Navigator.pop(context);
                _confirmLogout();
              },
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // F4: MaterialBanner pengingat jika ada buku jatuh tempo <= 2 hari
          if (dueSoon.isNotEmpty && !_bannerDismissed)
            MaterialBanner(
              backgroundColor: Colors.amber.shade100,
              leading: const Icon(
                Icons.warning_amber_rounded,
                color: Colors.deepOrange,
              ),
              content: Text(
                'Pengingat: Ada ${dueSoon.length} buku yang jatuh tempo dalam <= 2 hari (${dueSoon.first.book.title}).',
                style: const TextStyle(color: Colors.black87),
              ),
              actions: [
                TextButton(
                  onPressed: _openHistory,
                  child: const Text('LIHAT'),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _bannerDismissed = true;
                    });
                  },
                  child: const Text('TUTUP'),
                ),
              ],
            ),
          // Bonus (+3): Pencarian buku di katalog
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Cari judul atau penulis buku...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: displayedBooks.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.search_off, size: 56, color: Colors.grey),
                        SizedBox(height: 8),
                        Text(
                          'Buku tidak ditemukan',
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: displayedBooks.length,
                    itemBuilder: (context, index) {
                      final Book book = displayedBooks[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          onTap: () => _openDetail(book),
                          leading: Hero(
                            tag: 'book-cover-${book.id}',
                            child: Container(
                              width: 44,
                              height: 60,
                              decoration: BoxDecoration(
                                color: book.coverColor,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Icon(
                                Icons.menu_book_rounded,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          title: Text(
                            book.title,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(book.author),
                          trailing: Chip(
                            label: Text(
                              book.isAvailable ? 'Tersedia' : 'Dipinjam',
                              style: TextStyle(
                                color: book.isAvailable
                                    ? Colors.green.shade900
                                    : Colors.red.shade900,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                            backgroundColor: book.isAvailable
                                ? Colors.green.shade100
                                : Colors.red.shade100,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
