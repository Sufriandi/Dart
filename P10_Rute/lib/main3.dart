import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const FirstScreen(),
    );
  }
}

class FirstScreen extends StatelessWidget {
  const FirstScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('First Screen')),
      body: Center(
        child: ElevatedButton(
          child: const Text('Buka Screen 2'),
          onPressed: () {
            // Melakukan navigasi ke SecondScreen sambil menitipkan data (value: 2020)
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (BuildContext context) {
                  return const SecondScreen(value: 2020);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  // 1. Deklarasi variabel untuk menampung data kiriman dari Screen 1
  final int value;

  // 2. Constructor wajib diisi ('required') agar data dari Screen 1 wajib masuk saat halaman ini dipanggil
  const SecondScreen({Key? key, required this.value}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Second Screen')),
      body: Center(
        // Menggunakan Column agar teks dan tombol bisa tersusun vertikal ke bawah
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center, // Mengatur widget ke tengah layar
          children: <Widget>[
            const SizedBox(height: 20.0),

            // 3. Menampilkan isi data kiriman di dalam widget Text
            Text(
              'Nilai yang dikirim : $value',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10.0),

            ElevatedButton(
              child: const Text('Kembali ke Screen 1'),
              onPressed: () {
                // Menutup screen dan kembali ke halaman utama
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
