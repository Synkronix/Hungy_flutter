import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Latihan Widget & Validasi',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.cyan,
          foregroundColor: Colors.white,
        ),
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controller untuk mengambil nilai dari TextField
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Ubah kombinasi di bawah sesuai dengan nama dan NIM Anda masing-masing
  final String validUsername = "ari";
  final String validNim = "607012500067";

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Fungsi untuk melakukan validasi saat tombol diklik
  void _login() {
    String username = _usernameController.text.trim();
    String password = _passwordController.text.trim();

    // 1. Cek apakah textfield kosong atau tidak
    if (username.isEmpty || password.isEmpty) {
      _showSnackBar("Data tidak boleh kosong!", Colors.red);
      return;
    }

    // 2. Cek apakah kombinasi username (nama) dan password (nim) sudah benar
    if (username == validUsername && password == validNim) {
      _showSnackBar("Login Berhasil! Selamat datang, $username", Colors.green);
    } else {
      _showSnackBar("Username atau Password salah!", Colors.orange);
    }
  }

  // Fungsi pembantu untuk menampilkan SnackBar
  void _showSnackBar(String message, Color backgroundColor) {
    final snackBar = SnackBar(
      content: Text(message),
      backgroundColor: backgroundColor,
      duration: const Duration(seconds: 2),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Latihan Login Praktikum Widget'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Gambar dari Network (sesuai modul sebelumnya)
              ClipRRect(
                borderRadius: BorderRadius.circular(12.0),
                child: Image.asset(
                  'lib/assets/telyu.png',
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.fitHeight,
                ),
              ),
              const SizedBox(height: 20),
              
              // Text Judul
              const Text(
                'Silakan Login',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Serif",
                ),
              ),
              const SizedBox(height: 20),

              // TextField Username
              TextField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Username (Nama)',
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 16),

              // TextField Password
              TextField(
                controller: _passwordController,
                obscureText: true, // Menyembunyikan teks password
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Password (NIM)',
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
              const SizedBox(height: 24),

              // Tombol (Button)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _login,
                  child: const Text(
                    'LOGIN',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}