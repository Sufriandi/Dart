import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Snackbar Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const Home(),
    );
  }
}

class Home extends StatelessWidget {
  const Home({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Coba Widget - Snackbar')),
      body: Center(
        // Menggunakan Builder untuk membuat BuildContext baru (context1) di bawah Scaffold
        child: Builder(
          builder: (BuildContext context1) {
            return ElevatedButton(
              child: const Text('Tampilkan Snackbar'),
              onPressed: () {
                // 1. Membuat objek SnackBar beserta isi pesannya
                const snackBar = SnackBar(
                  content: Text('Pesan ditampilkan dengan cara pertama'),
                  duration: Duration(seconds: 3), // Durasi tampil snackbar
                );

                // 2. Memanggil ScaffoldMessenger menggunakan context1 yang tepat
                ScaffoldMessenger.of(context1).showSnackBar(snackBar);
              },
            );
          },
        ),
      ),
    );
  }
}
