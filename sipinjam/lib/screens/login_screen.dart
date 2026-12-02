import 'dart:async';
import 'package:flutter/material.dart';
import '../models/user.dart';
import '../utils/app_data.dart';
import '../utils/notifier.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  int _failedAttempts = 0;
  bool _isLocked = false;
  int _remainingSeconds = 0;
  Timer? _lockTimer;

  @override
  void dispose() {
    _lockTimer?.cancel();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _startLockCountdown() {
    setState(() {
      _isLocked = true;
      _remainingSeconds = 30;
    });

    _lockTimer?.cancel();
    _lockTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        _remainingSeconds--;
        if (_remainingSeconds <= 0) {
          _isLocked = false;
          _failedAttempts = 0;
          timer.cancel();
        }
      });
    });
  }

  Future<void> _handleLogin() async {
    if (_isLocked) return;

    final String username = _usernameController.text.trim();
    final String password = _passwordController.text.trim();

    if (username.isEmpty && password.isEmpty) {
      Notifier.showError(context, 'Field Username dan Password masih kosong!');
      return;
    }
    if (username.isEmpty) {
      Notifier.showError(context, 'Field Username tidak boleh kosong!');
      return;
    }
    if (password.isEmpty) {
      Notifier.showError(context, 'Field Password (NIM) tidak boleh kosong!');
      return;
    }

    if (username == AppData.validUsername &&
        password == AppData.validPassword) {
      final User user = User(nama: username, nim: password);
      AppData.currentUser = user;
      Navigator.pushReplacementNamed(
        context,
        '/home',
        arguments: user,
      );
    } else {
      _failedAttempts++;
      final int sisaKesempatan = 3 - _failedAttempts;

      if (sisaKesempatan <= 0) {
        _startLockCountdown();
        await Notifier.showAlert(
          context,
          'Akun terkunci sementara',
          'Anda telah gagal login 3 kali. Tombol login dinonaktifkan selama 30 detik.',
          barrierDismissible: false,
        );
      } else {
        Notifier.showError(
          context,
          'Username atau password salah. Sisa kesempatan: $sisaKesempatan',
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(
                    Icons.local_library_rounded,
                    size: 64,
                    color: Colors.indigo,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'SiPinjam',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'Perpustakaan Kampus',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _usernameController,
                    decoration: const InputDecoration(
                      labelText: 'Username (Nama Lengkap)',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Password (NIM)',
                      prefixIcon: Icon(Icons.lock),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: _isLocked ? null : _handleLogin,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text(
                      _isLocked
                          ? 'Terkunci ($_remainingSeconds detik)'
                          : 'Login',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
