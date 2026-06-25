import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Evaluasi Navigasi Modul 10',
      theme: ThemeData(primarySwatch: Colors.blue),
      // Mendaftarkan Named Routes untuk setiap halaman sesuai data pengujian
      initialRoute: '/login',
      routes: {
        '/login': (BuildContext context) => const HalamanLogin(),
        '/beranda': (BuildContext context) => const HalamanBeranda(),
        '/product': (BuildContext context) => const HalamanProduct(),
        '/profil': (BuildContext context) => const HalamanProfil(),
        '/about': (BuildContext context) => const HalamanAboutApp(),
      },
    );
  }
}

// ==========================================
// KELAS GLOBAL NAVIGATION DRAWER (SOAL NO. 2)
// ==========================================
Widget buildNavigationDrawer(BuildContext context) {
  return Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        const UserAccountsDrawerHeader(
          currentAccountPicture: CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.person, size: 50, color: Colors.blue),
          ),
          accountEmail: Text('sufriandi@polbeng.ac.id'),
          accountName: Text(
            'Sufriandi',
            style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
          ),
          decoration: BoxDecoration(color: Colors.blue),
        ),
        ListTile(
          title: const Text('Halaman Beranda'),
          leading: const Icon(Icons.home),
          onTap: () {
            Navigator.pushReplacementNamed(context, '/beranda');
          },
        ),
        const Divider(),
        ListTile(
          title: const Text('Halaman Product'),
          leading: const Icon(Icons.shopping_bag),
          onTap: () {
            Navigator.pushReplacementNamed(context, '/product');
          },
        ),
        const Divider(),
        ListTile(
          title: const Text('Halaman Profil'),
          leading: const Icon(Icons.account_box),
          onTap: () {
            Navigator.pushReplacementNamed(context, '/profil');
          },
        ),
        const Divider(),
        ListTile(
          title: const Text('Halaman About App'),
          leading: const Icon(Icons.info),
          onTap: () {
            Navigator.pushReplacementNamed(context, '/about');
          },
        ),
        const Divider(),
        // FITUR LOGOUT (DATA PENGUJIAN F)
        ListTile(
          title: const Text('Logout', style: TextStyle(color: Colors.red)),
          leading: const Icon(Icons.logout, color: Colors.red),
          onTap: () {
            // Reset tumpukan halaman dan paksa kembali ke Halaman Login
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/login',
              (route) => false,
            );
          },
        ),
      ],
    ),
  );
}

// ==========================================
// DESAIN LAYAR SETIAP HALAMAN (SOAL NO. 1)
// ==========================================

// a. HALAMAN LOGIN
class HalamanLogin extends StatelessWidget {
  const HalamanLogin({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Login')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_person, size: 80, color: Colors.blue),
            const SizedBox(height: 20),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed: () {
                // Menuju beranda dan menghancurkan halaman login dari memori stack
                Navigator.pushReplacementNamed(context, '/beranda');
              },
              child: const Text('Masuk'),
            ),
          ],
        ),
      ),
    );
  }
}

// b. HALAMAN BERANDA
class HalamanBeranda extends StatelessWidget {
  const HalamanBeranda({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: buildNavigationDrawer(context),
      appBar: AppBar(title: const Text('Halaman Beranda')),
      body: const Center(
        child: Text(
          'Selamat Datang di Aplikasi Utama!',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// c. HALAMAN PRODUCT
class HalamanProduct extends StatelessWidget {
  const HalamanProduct({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // List data produk tiruan
    final List<String> produkList = [
      'Laptop Asus',
      'Mouse Logitech',
      'Keyboard Mechanical',
    ];

    return Scaffold(
      drawer: buildNavigationDrawer(context),
      appBar: AppBar(title: const Text('Halaman Product')),
      body: ListView.builder(
        itemCount: produkList.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.shopping_cart, color: Colors.blue),
              title: Text(produkList[index]),
              subtitle: const Text('Klik untuk detail produk (Kirim Data)'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // SOAL NO 3: Skenario Pengiriman Data ke Halaman Detail via Constructor
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        HalamanDetailProduct(namaProduk: produkList[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// SOAL NO 3: SUB-HALAMAN DETAIL UNTUK MENERIMA DATA KIRIMAN
class HalamanDetailProduct extends StatelessWidget {
  final String namaProduk; // Variabel penampung data kiriman

  const HalamanDetailProduct({Key? key, required this.namaProduk})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Produk')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.card_giftcard, size: 100, color: Colors.orange),
            const SizedBox(height: 20),
            // Menampilkan data yang dikirim dari Halaman Product
            Text(
              'Nama Produk: $namaProduk',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali ke Katalog'),
            ),
          ],
        ),
      ),
    );
  }
}

// d. HALAMAN PROFIL
class HalamanProfil extends StatelessWidget {
  const HalamanProfil({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: buildNavigationDrawer(context),
      appBar: AppBar(title: const Text('Halaman Profil')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue,
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
            SizedBox(height: 15),
            Text(
              'Nama:  Sufriandi',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              'Prodi: D4 Rekayasa Perangkat Lunak',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

// e. HALAMAN ABOUT APP
class HalamanAboutApp extends StatelessWidget {
  const HalamanAboutApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: buildNavigationDrawer(context),
      appBar: AppBar(title: const Text('Halaman About App')),
      body: const Padding(
        padding: EdgeInsets.all(20.0),
        child: Center(
          child: Text(
            'Aplikasi ini dibangun untuk memenuhi kriteria tugas evaluasi praktikum Modul 10 mengenai Rute dan Navigasi Layar.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
