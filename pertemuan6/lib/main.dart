import 'package:flutter/material.dart';

// Gunakan relative import jika file berada di folder lib yang sama untuk mengatasi error/garis kuning
import 'Shopee.dart';
import 'appnavbar.dart';
import 'navigationbar.dart';
import 'navtabbar.dart';

void main() {
  runApp(const TokoOnlineApp());
}

class TokoOnlineApp extends StatelessWidget {
  const TokoOnlineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Pertemuan 6',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainMenuScreen(), // Menjadikan MainMenuScreen sebagai halaman pertama yang muncul
    );
  }
}

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pilih Halaman')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // Catatan: Ganti 'ShopeeScreen' dengan nama class yang ada di dalam file Shopee.dart
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TokoOnlineApp(),
                  ),
                );
              },
              child: const Text('Buka Halaman Shopee'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Catatan: Ganti 'AppNavBarScreen' dengan nama class yang ada di dalam file appnavbar.dart
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const NavigasiApp()),
                );
              },
              child: const Text('Buka Halaman App NavBar'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Catatan: Ganti 'NavigationBarScreen' dengan nama class yang ada di dalam file navigationbar.dart
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const NavBar()),
                );
              },
              child: const Text('Buka Halaman Navigation Bar'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Catatan: Ganti 'NavTabBarScreen' dengan nama class yang ada di dalam file navtabbar.dart
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const NavTabBar()),
                );
              },
              child: const Text('Buka Halaman Nav Tab Bar'),
            ),
          ],
        ),
      ),
    );
  }
}
