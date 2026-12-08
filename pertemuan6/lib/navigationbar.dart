import 'package:flutter/material.dart';

void main() {
  runApp(const NavBar());
}

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Contoh NavigationBar',

      // Menggunakan Material 3
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),

      home: const MainPage(),
    );
  }
}

// =====================================================
// HALAMAN UTAMA
// =====================================================

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  // Menyimpan index menu yang sedang aktif
  int _selectedIndex = 0;

  // Daftar halaman
  final List<Widget> _pages = [
    const HomePage(),
    const ProductPage(),
    const CartPage(),
    const ProfilePage(),
  ];

  // Fungsi ketika NavigationBar dipilih
  void _onDestinationSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menampilkan halaman sesuai index
      body: _pages[_selectedIndex],

      // NavigationBar
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,

        onDestinationSelected: _onDestinationSelected,

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),

          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag),
            label: 'Produk',
          ),

          NavigationDestination(
            icon: Icon(Icons.shopping_cart_outlined),
            selectedIcon: Icon(Icons.shopping_cart),
            label: 'Keranjang',
          ),

          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// =====================================================
// HALAMAN HOME
// =====================================================

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.home, size: 90),

            SizedBox(height: 20),

            Text(
              'Selamat Datang',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text('Ini adalah halaman utama aplikasi.'),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// HALAMAN PRODUK
// =====================================================

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produk')),

      body: ListView(
        padding: const EdgeInsets.all(16),

        children: [
          const Text(
            'Daftar Produk',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          // PRODUK 1
          Card(
            child: ListTile(
              leading: const Icon(Icons.phone_android, size: 45),

              title: const Text('Smartphone'),

              subtitle: const Text('Rp3.500.000'),

              trailing: const Icon(Icons.arrow_forward_ios, size: 18),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DetailProductPage(
                      nama: 'Smartphone',
                      harga: 'Rp3.500.000',
                      icon: Icons.phone_android,
                    ),
                  ),
                );
              },
            ),
          ),

          // PRODUK 2
          Card(
            child: ListTile(
              leading: const Icon(Icons.laptop, size: 45),

              title: const Text('Laptop'),

              subtitle: const Text('Rp8.000.000'),

              trailing: const Icon(Icons.arrow_forward_ios, size: 18),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DetailProductPage(
                      nama: 'Laptop',
                      harga: 'Rp8.000.000',
                      icon: Icons.laptop,
                    ),
                  ),
                );
              },
            ),
          ),

          // PRODUK 3
          Card(
            child: ListTile(
              leading: const Icon(Icons.headphones, size: 45),

              title: const Text('Headphone'),

              subtitle: const Text('Rp750.000'),

              trailing: const Icon(Icons.arrow_forward_ios, size: 18),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DetailProductPage(
                      nama: 'Headphone',
                      harga: 'Rp750.000',
                      icon: Icons.headphones,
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

// =====================================================
// HALAMAN KERANJANG
// =====================================================

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang')),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.shopping_cart, size: 90),

            SizedBox(height: 20),

            Text(
              'Keranjang Belanja',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text('Belum ada produk di keranjang.'),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// HALAMAN PROFIL
// =====================================================

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            CircleAvatar(radius: 55, child: Icon(Icons.person, size: 65)),

            SizedBox(height: 20),

            Text(
              'Agus Suheri',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text('Pengguna Aplikasi'),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// HALAMAN DETAIL PRODUK
// =====================================================

class DetailProductPage extends StatelessWidget {
  final String nama;
  final String harga;
  final IconData icon;

  const DetailProductPage({
    super.key,
    required this.nama,
    required this.harga,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail $nama')),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 130),

            const SizedBox(height: 25),

            Text(
              nama,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            Text(harga, style: const TextStyle(fontSize: 22)),

            const SizedBox(height: 30),

            FilledButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('$nama ditambahkan ke keranjang')),
                );
              },

              icon: const Icon(Icons.shopping_cart),

              label: const Text('Tambah ke Keranjang'),
            ),
          ],
        ),
      ),
    );
  }
}
