import 'package:flutter/material.dart';
import '../models/book.dart';
import '../models/loan.dart';
import '../utils/app_data.dart';
import '../utils/notifier.dart';

class BookDetailScreen extends StatefulWidget {
  final Book book;

  const BookDetailScreen({super.key, required this.book});

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  Future<void> _goToLoanForm() async {
    final Object? result = await Navigator.pushNamed(
      context,
      '/loan-form',
      arguments: widget.book,
    );

    if (!mounted) return;

    if (result is Loan) {
      setState(() {});
      Notifier.showSuccess(
        context,
        'Buku ${result.book.title} berhasil dipinjam hingga ${AppData.formatDate(result.dueDate)}',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final Book book = widget.book;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Buku'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Hero(
                tag: 'book-cover-${book.id}',
                child: Container(
                  width: 140,
                  height: 190,
                  decoration: BoxDecoration(
                    color: book.coverColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 8,
                        offset: Offset(0, 4),
                        color: Colors.black26,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.menu_book_rounded,
                    size: 64,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              book.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Penulis: ${book.author}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 12),
            Center(
              child: Chip(
                label: Text(
                  book.isAvailable ? 'Status: Tersedia' : 'Status: Dipinjam',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: book.isAvailable
                        ? Colors.green.shade900
                        : Colors.red.shade900,
                  ),
                ),
                backgroundColor: book.isAvailable
                    ? Colors.green.shade100
                    : Colors.red.shade100,
              ),
            ),
            const Divider(height: 32),
            Text(
              'Kategori: ${book.category}',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              book.synopsis,
              style: const TextStyle(height: 1.5),
            ),
            const SizedBox(height: 32),
            FilledButton.icon(
              onPressed: book.isAvailable ? _goToLoanForm : null,
              icon: const Icon(Icons.bookmark_add),
              label: Text(
                book.isAvailable ? 'Pinjam Buku' : 'Sedang Dipinjam',
              ),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
