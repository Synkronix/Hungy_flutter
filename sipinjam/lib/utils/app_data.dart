import 'package:flutter/material.dart';
import '../models/book.dart';
import '../models/loan.dart';
import '../models/user.dart';

class AppData {
  // Sesuaikan dengan Nama dan NIM Anda untuk validasi F1
  static const String validUsername = 'ari';
  static const String validPassword = '123456';

  // State global ThemeMode untuk Bonus Mode Gelap/Terang
  static final ValueNotifier<ThemeMode> themeModeNotifier =
      ValueNotifier<ThemeMode>(ThemeMode.light);

  static User? currentUser;

  static final List<Book> books = [
    Book(
      id: 'BK-01',
      title: 'Clean Code',
      author: 'Robert C. Martin',
      category: 'Rekayasa Perangkat Lunak',
      synopsis:
          'Panduan menulis kode yang bersih, mudah dibaca, terstruktur, dan mudah dipelihara.',
      coverColor: Colors.indigo,
    ),
    Book(
      id: 'BK-02',
      title: 'Flutter in Action',
      author: 'Eric Windmill',
      category: 'Pemrograman Mobile',
      synopsis:
          'Membangun antarmuka aplikasi mobile lintas platform yang responsif menggunakan Flutter dan Dart.',
      coverColor: Colors.blue,
    ),
    Book(
      id: 'BK-03',
      title: 'Algoritma & Struktur Data',
      author: 'Rinaldi Munir',
      category: 'Ilmu Komputer',
      synopsis:
          'Pembahasan mendalam mengenai analisis kompleksitas algoritma, pohon, graf, dan pemrograman dinamis.',
      coverColor: Colors.teal,
    ),
    Book(
      id: 'BK-04',
      title: 'Database System Concepts',
      author: 'Abraham Silberschatz',
      category: 'Basis Data',
      synopsis:
          'Konsep perancangan basis data relasional, normalisasi, transaksi, dan optimasi kueri SQL.',
      coverColor: Colors.deepOrange,
    ),
    Book(
      id: 'BK-05',
      title: 'Design Patterns',
      author: 'Erich Gamma dkk.',
      category: 'Arsitektur Sistem',
      synopsis:
          'Katalog pola desain berorientasi objek yang dapat digunakan kembali untuk menyelesaikan masalah arsitektur umum.',
      coverColor: Colors.purple,
    ),
    Book(
      id: 'BK-06',
      title: 'The Pragmatic Programmer',
      author: 'Andrew Hunt & David Thomas',
      category: 'Pengembangan Karir IT',
      synopsis:
          'Kumpulan prinsip praktis dan filosofi pengembangan perangkat lunak modern dari tingkat kode hingga arsitektur.',
      coverColor: Colors.brown,
    ),
    Book(
      id: 'BK-07',
      title: 'Jaringan Komputer Dasar',
      author: 'Andrew S. Tanenbaum',
      category: 'Jaringan & Infrastruktur',
      synopsis:
          'Pengantar protokol jaringan TCP/IP, routing, keamanan jaringan, dan arsitektur internet modern.',
      coverColor: Colors.cyan.shade800,
    ),
    Book(
      id: 'BK-08',
      title: 'Interaksi Manusia & Komputer',
      author: 'Alan Dix',
      category: 'UI/UX Design',
      synopsis:
          'Prinsip ergonomi kognitif, evaluasi usability, dan perancangan antarmuka berpusat pada pengguna.',
      coverColor: Colors.pink.shade700,
      isAvailable: false,
    ),
  ];

  // Contoh peminjaman aktif awal (jatuh tempo besok / <= 2 hari)
  // agar MaterialBanner pada F4 dan Badge pada F2 dapat langsung diuji.
  static final List<Loan> activeLoans = [
    Loan(
      id: 'LN-INIT',
      book: books[7],
      borrower: const User(nama: validUsername, nim: validPassword),
      startDate: DateTime.now().subtract(const Duration(days: 6)),
      dueDate: DateTime.now().add(const Duration(days: 1)),
    ),
  ];

  static String formatDate(DateTime date) {
    const List<String> bulan = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    return '${date.day.toString().padLeft(2, '0')} ${bulan[date.month - 1]} ${date.year}';
  }
}
