import 'package:flutter/material.dart';

void main() {
  runApp(const NavTabBar());
}

class NavTabBar extends StatelessWidget {
  const NavTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Contoh TabBar',

      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),

      home: const HomePage(),
    );
  }
}

// ==================================================
// HALAMAN UTAMA
// ==================================================

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,

      child: Scaffold(
        // ==========================================
        // APPBAR
        // ==========================================

        appBar: AppBar(
          title: const Text('Aplikasi Toko'),

          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Beranda'),

              Tab(icon: Icon(Icons.shopping_bag), text: 'Produk'),

              Tab(icon: Icon(Icons.person), text: 'Profil'),
            ],
          ),
        ),

        // ==========================================
        // ISI TAB
        // ==========================================
        body: const TabBarView(
          children: [HomeTab(), ProductTab(), ProfileTab()],
        ),
      ),
    );
  }
}

// ==================================================
// TAB BERANDA
// ==================================================

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: const [
          Icon(Icons.home, size: 100),

          SizedBox(height: 20),

          Text(
            'Selamat Datang',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 10),

          Text('Ini adalah halaman beranda.'),
        ],
      ),
    );
  }
}

// ==================================================
// TAB PRODUK
// ==================================================

class ProductTab extends StatelessWidget {
  const ProductTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),

      children: [
        const Text(
          'Daftar Produk',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 15),

        Card(
          child: ListTile(
            leading: const Icon(Icons.phone_android, size: 45),

            title: const Text('Smartphone'),

            subtitle: const Text('Rp3.500.000'),
          ),
        ),

        Card(
          child: ListTile(
            leading: const Icon(Icons.laptop, size: 45),

            title: const Text('Laptop'),

            subtitle: const Text('Rp8.000.000'),
          ),
        ),

        Card(
          child: ListTile(
            leading: const Icon(Icons.headphones, size: 45),

            title: const Text('Headphone'),

            subtitle: const Text('Rp750.000'),
          ),
        ),
      ],
    );
  }
}

// ==================================================
// TAB PROFIL
// ==================================================

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: const [
          CircleAvatar(radius: 50, child: Icon(Icons.person, size: 60)),

          SizedBox(height: 20),

          Text(
            'Agus Suheri',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 10),

          Text('Pengguna Aplikasi'),
        ],
      ),
    );
  }
}
