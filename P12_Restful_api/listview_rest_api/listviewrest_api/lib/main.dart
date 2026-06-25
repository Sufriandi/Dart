import 'package:flutter/material.dart';
import 'job_listview.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Job Portal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true, // Menjaga warna biru solid klasik sesuai petunjuk modul
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Job Portal'),
        ),
        body: const JobsListView(),
      ),
    );
  }
}