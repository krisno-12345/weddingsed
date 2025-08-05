import 'package:flutter/material.dart';
import '../service/google_auth_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isLoggedIn = false;
  String? _userEmail;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final user = await GoogleAuthService.instance.getCurrentUser();
    setState(() {
      _isLoggedIn = user != null;
      _userEmail = user?.email;
    });
  }

  Future<void> _handleLogin() async {
    final user = await GoogleAuthService.instance.signInWithGoogle();
    if (user != null) {
      setState(() {
        _isLoggedIn = true;
        _userEmail = user.email;
      });
    }
  }

  Future<void> _handleLogout() async {
    await GoogleAuthService.instance.signOut();
    setState(() {
      _isLoggedIn = false;
      _userEmail = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WeddingSed'),
        actions: [
          if (_isLoggedIn)
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: _handleLogout,
            ),
        ],
      ),
      body: Center(
        child: _isLoggedIn
            ? Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Login sebagai $_userEmail'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/photo'),
              child: const Text('Ambil / Upload Foto'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/frame'),
              child: const Text('Tambahkan Frame'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/upload'),
              child: const Text('Upload ke Google Drive'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/qr'),
              child: const Text('Bagikan via QR Code'),
            ),
          ],
        )
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Silakan login untuk menggunakan fitur.'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _handleLogin,
              child: const Text('Login dengan Google'),
            ),
          ],
        ),
      ),
    );
  }
}
