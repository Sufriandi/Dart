import 'package:flutter/material.dart';

void main() {
  runApp(const EvaluasiModul9());
}

class EvaluasiModul9 extends StatelessWidget {
  const EvaluasiModul9({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Evaluasi Modul 9',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const FormEvaluasiScreen(),
    );
  }
}

class FormEvaluasiScreen extends StatefulWidget {
  const FormEvaluasiScreen({super.key});

  @override
  State<FormEvaluasiScreen> createState() => _FormEvaluasiScreenState();
}

class _FormEvaluasiScreenState extends State<FormEvaluasiScreen> {
  // GlobalKey untuk mengeksekusi validasi seluruh form
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Controller untuk menangkap dan membandingkan input data
  final TextEditingController _usernameCtrl = TextEditingController();
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _phoneCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
  final TextEditingController _confirmPassCtrl = TextEditingController();
  
  // Variabel penampung nilai Dropdown Role
  String? _selectedRole;

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmPassCtrl.dispose();
    super.dispose();
  }

  // Fungsi saat tombol Submit ditekan
  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Jika seluruh form lolos uji validasi, tampilkan Alert Dialog
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Registrasi Berhasil!'),
            content: Text(
              'Username : ${_usernameCtrl.text}\n'
              'Email : ${_emailCtrl.text}\n'
              'Nomor HP : ${_phoneCtrl.text}\n'
              'Role : ${_selectedRole == "0" ? "User" : "Admin"}',
              style: const TextStyle(height: 1.5, fontSize: 16),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('TUTUP'),
              )
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Evaluasi Form Pendaftaran'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // 1. FIELD USERNAME
              TextFormField(
                controller: _usernameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Username',
                  hintText: 'Masukkan Username',
                  icon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Username tidak boleh kosong';
                  }
                  if (value.length < 4 || value.length > 25) {
                    return 'Panjang karakter harus 4 - 25';
                  }
                  // Regex: Memastikan tidak ada angka di dalam string
                  if (RegExp(r'[0-9]').hasMatch(value)) {
                    return 'Username tidak boleh mengandung angka';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15.0),

              // 2. FIELD EMAIL
              TextFormField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  hintText: 'contoh: wikan@gmail.com',
                  icon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email tidak boleh kosong';
                  }
                  if (value.length < 4 || value.length > 25) {
                    return 'Panjang karakter harus 4 - 25';
                  }
                  // Memastikan ada simbol @ dan . pada email
                  if (!value.contains('@') || !value.contains('.')) {
                    return 'Email harus mengandung simbol (contoh: @ dan .)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15.0),

              // 3. FIELD NOMOR HP
              TextFormField(
                controller: _phoneCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Nomor HP',
                  hintText: 'contoh: 081234567890',
                  icon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nomor HP tidak boleh kosong';
                  }
                  if (value.length < 10 || value.length > 12) {
                    return 'Panjang karakter harus 10 - 12';
                  }
                  // Regex: Memastikan hanya angka yang diinput
                  if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                    return 'Nomor HP harus berupa angka';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15.0),

              // 4. FIELD PASSWORD
              TextFormField(
                controller: _passwordCtrl,
                obscureText: true, // Menyembunyikan teks ketikan sandi
                decoration: const InputDecoration(
                  labelText: 'Password',
                  icon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password tidak boleh kosong';
                  }
                  if (value.length < 4 || value.length > 25) {
                    return 'Panjang karakter harus 4 - 25';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15.0),

              // 5. FIELD CONFIRM PASSWORD
              TextFormField(
                controller: _confirmPassCtrl,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Confirm Password',
                  icon: Icon(Icons.lock_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Confirm Password tidak boleh kosong';
                  }
                  if (value.length < 4 || value.length > 25) {
                    return 'Panjang karakter harus 4 - 25';
                  }
                  // Mengecek apakah nilainya persis sama dengan field Password
                  if (value != _passwordCtrl.text) {
                    return 'Password tidak cocok, silakan periksa kembali';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15.0),

              // 6. FIELD ROLE (Dropdown)
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Pilih Role',
                  icon: Icon(Icons.admin_panel_settings),
                  border: OutlineInputBorder(),
                ),
                value: _selectedRole,
                items: const [
                  DropdownMenuItem(value: '0', child: Text('User')),
                  DropdownMenuItem(value: '1', child: Text('Admin')),
                ],
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedRole = newValue;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Role wajib dipilih';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30.0),

              // TOMBOL SUBMIT
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: _submitForm,
                child: const Text('SUBMIT DATA'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}