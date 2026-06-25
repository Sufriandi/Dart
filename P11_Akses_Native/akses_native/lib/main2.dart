import 'package:flutter/material.dart';
import 'package:flutter_sms/flutter_sms.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Send SMS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true, // Tetap menggunakan Material 3 sesuai proyek kamu
      ),
      home: const MyHomePage(title: 'Demo kirim SMS'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({required this.title, super.key});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _numController = TextEditingController();
  final TextEditingController _msgController = TextEditingController();
  String _message = '';

  @override
  void dispose() {
    _numController.dispose();
    _msgController.dispose();
    super.dispose();
  }

  void _sendSMS(List<String> numbers, String message) async {
    try {
      // PERBAIKAN: Menghapus baris sendDirect karena tidak didukung pustaka terbaru
      String result = await sendSMS(
        message: message,
        recipients: numbers,
      );
      setState(() => _message = result);
    } catch (error) {
      setState(() => _message = error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: ListView(
            children: <Widget>[
              TextField(
                controller: _numController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  hintText: 'Masukan nomor handphone',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 30.0),
              TextField(
                controller: _msgController,
                maxLines: 5,
                decoration: const InputDecoration(
                  hintText: 'Pesan SMS',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20.0),
              Center(
                child: Text(
                  _message,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Kirim SMS',
        onPressed: () {
          if (_numController.text.isNotEmpty) {
            List<String> numbers = [_numController.text];
            _sendSMS(numbers, _msgController.text);
          } else {
            setState(() => _message = 'Nomor handphone wajib diisi');
          }
        },
        child: const Icon(Icons.sms),
      ),
    );
  }
}