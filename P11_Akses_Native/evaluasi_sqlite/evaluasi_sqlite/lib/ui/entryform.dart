import 'package:flutter/material.dart';
import '../helpers/dbhelper.dart';
import '../models/kabupaten.dart';

class EntryForm extends StatefulWidget {
  const EntryForm({super.key});

  @override
  State<EntryForm> createState() => _EntryFormState();
}

class _EntryFormState extends State<EntryForm> {
  final _formKey = GlobalKey<FormState>();
  final _nama = TextEditingController();
  final _logoUrl = TextEditingController();
  final _pusatPem = TextEditingController();
  final _bupati = TextEditingController();
  final _luas = TextEditingController();
  final _penduduk = TextEditingController();
  final _kecamatan = TextEditingController();
  final _kelurahan = TextEditingController();
  final _desa = TextEditingController();
  final _link = TextEditingController();

  @override
  void dispose() {
    _nama.dispose(); _logoUrl.dispose(); _pusatPem.dispose(); _bupati.dispose();
    _luas.dispose(); _penduduk.dispose(); _kecamatan.dispose(); _kelurahan.dispose();
    _desa.dispose(); _link.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Kabupaten/Kota')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(controller: _nama, decoration: const InputDecoration(labelText: 'Nama Kabupaten/Kota'), validator: (v) => v!.isEmpty ? 'Wajib diisi' : null),
            TextFormField(controller: _logoUrl, decoration: const InputDecoration(labelText: 'URL Link Gambar Logo (Internet)')),
            TextFormField(controller: _pusatPem, decoration: const InputDecoration(labelText: 'Pusat Pemerintahan')),
            TextFormField(controller: _bupati, decoration: const InputDecoration(labelText: 'Nama Bupati / Walikota')),
            TextFormField(controller: _luas, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Luas Wilayah (km²)')),
            TextFormField(controller: _penduduk, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Jumlah Penduduk')),
            TextFormField(controller: _kecamatan, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Jumlah Kecamatan')),
            TextFormField(controller: _kelurahan, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Jumlah Kelurahan')),
            TextFormField(controller: _desa, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Jumlah Desa')),
            TextFormField(controller: _link, decoration: const InputDecoration(labelText: 'Website Official (https://...)'), validator: (v) => v!.isEmpty ? 'Wajib diisi' : null),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  final kab = Kabupaten(
                    nama: _nama.text,
                    logoUrl: _logoUrl.text,
                    pusatPemerintahan: _pusatPem.text,
                    bupati: _bupati.text,
                    luasWilayah: double.tryParse(_luas.text) ?? 0.0,
                    jumlahPenduduk: int.tryParse(_penduduk.text) ?? 0,
                    jumlahKecamatan: int.tryParse(_kecamatan.text) ?? 0,
                    jumlahKelurahan: int.tryParse(_kelurahan.text) ?? 0,
                    jumlahDesa: int.tryParse(_desa.text) ?? 0,
                    linkOfficial: _link.text,
                  );
                  await DbHelper.insert(kab);
                  if (mounted) Navigator.pop(context, true);
                }
              },
              child: const Text('Simpan Data'),
            )
          ],
        ),
      ),
    );
  }
}