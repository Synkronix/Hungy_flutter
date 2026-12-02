import 'package:flutter/material.dart';
import 'models/book.dart';
import 'models/user.dart';
import 'screens/book_catalog_screen.dart';
import 'screens/book_detail_screen.dart';
import 'screens/loan_form_screen.dart';
import 'screens/loan_history_screen.dart';
import 'screens/login_screen.dart';
import 'screens/not_found_screen.dart';
import 'utils/app_data.dart';

void main() {
  runApp(const SiPinjamApp());
}

class SiPinjamApp extends StatelessWidget {
  const SiPinjamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppData.themeModeNotifier,
      builder: (context, currentThemeMode, _) {
        return MaterialApp(
          title: 'SiPinjam',
          debugShowCheckedModeBanner: false,
          themeMode: currentThemeMode,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.indigo,
              brightness: Brightness.light,
            ),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.indigo,
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          initialRoute: '/login',
          onGenerateRoute: (RouteSettings settings) {
            switch (settings.name) {
              case '/login':
                return MaterialPageRoute(
                  settings: settings,
                  builder: (_) => const LoginScreen(),
                );
              case '/home':
                final user = (settings.arguments as User?) ??
                    AppData.currentUser ??
                    const User(
                      nama: AppData.validUsername,
                      nim: AppData.validPassword,
                    );
                return MaterialPageRoute(
                  settings: settings,
                  builder: (_) => BookCatalogScreen(user: user),
                );
              case '/detail':
                final book = settings.arguments as Book;
                return MaterialPageRoute(
                  settings: settings,
                  builder: (_) => BookDetailScreen(book: book),
                );
              case '/loan-form':
                final book = settings.arguments as Book;
                return MaterialPageRoute(
                  settings: settings,
                  builder: (_) => LoanFormScreen(book: book),
                );
              case '/history':
                return MaterialPageRoute(
                  settings: settings,
                  builder: (_) => const LoanHistoryScreen(),
                );
              default:
                return MaterialPageRoute(
                  settings: settings,
                  builder: (_) => const NotFoundScreen(),
                );
            }
          },
        );
      },
    );
  }
}