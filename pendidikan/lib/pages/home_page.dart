import 'package:flutter/material.dart';
import 'package:pendidikan/pages/beranda_page.dart';
import 'package:pendidikan/pages/identitas_page.dart';
import 'package:pendidikan/pages/kelompok_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    BerandaPage(),
    IdentitasPage(),
    KelompokPage(),
  ];

  final List<String> titles = const [
    'EduSmart',
    'Identitas Aplikasi',
    'Anggota Kelompok',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titles[selectedIndex])),
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) => setState(() => selectedIndex = index),
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Identitas'),
          BottomNavigationBarItem(icon: Icon(Icons.groups), label: 'Kelompok'),
        ],
      ),
    );
  }
}
