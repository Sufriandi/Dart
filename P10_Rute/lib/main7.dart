import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bottom Navigation Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainPage(),
    );
  }
}

// Ini adalah Halaman Utama yang memegang kontrol navigasi bawah
class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  // STEP 1: Membuat daftar (List) objek halaman: Home, Product, dan Profil
  final List<Widget> _pages = [const Home(), const Product(), const Profil()];

  // STEP 2: Mendeklarasikan variabel index aktif (default: 0 = Home)
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Coba Bottom Navigation')),

      // STEP 4: Mendefinisikan body berdasarkan index yang sedang aktif
      body: _pages.elementAt(_selectedIndex),

      // STEP 3: Mengisi properti bottomNavigationBar bawaan Scaffold
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_shopping_cart),
            label: 'Product',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
        // Menentukan item mana yang menyala berdasarkan nilai variabel _selectedIndex
        currentIndex: _selectedIndex,

        // Jenis tipe bottom navigation (fixed = posisi ikon tetap/tidak bergeser)
        type: BottomNavigationBarType.fixed,

        // Warna item saat aktif/diklik
        fixedColor: Colors.blue,

        // Aksi ketika salah satu menu di bawah diklik
        onTap: (index) {
          setState(() {
            // Mengubah nilai _selectedIndex dengan index menu yang diklik user
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}

// CATATAN MODUL: Halaman-halaman sub-menu di bawah ini tidak perlu pakai Scaffold lagi!
// Cukup menggunakan Container atau Center saja karena induknya sudah memakai Scaffold.

class Home extends StatelessWidget {
  const Home({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Halaman Home'));
  }
}

class Product extends StatelessWidget {
  const Product({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Halaman product'));
  }
}

class Profil extends StatelessWidget {
  const Profil({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Halaman profile'));
  }
}
