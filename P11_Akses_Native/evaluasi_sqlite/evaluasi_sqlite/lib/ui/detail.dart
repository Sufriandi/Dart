import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/kabupaten.dart';

class DetailPage extends StatelessWidget {
  final Kabupaten kabupaten;
  const DetailPage({required this.kabupaten, super.key});

  Future<void> _launchWebsite(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Tidak dapat membuka website $urlString');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail ${kabupaten.nama}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Center(
              child: kabupaten.logoUrl.isNotEmpty
                  ? Image.network(kabupaten.logoUrl, height: 120, errorBuilder: (_, __, ___) => const Icon(Icons.image, size: 80))
                  : const Icon(Icons.image, size: 80),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildRow('Nama Daerah', kabupaten.nama),
                    _buildRow('Pusat Pemerintahan', kabupaten.pusatPemerintahan),
                    _buildRow('Bupati / Walikota', kabupaten.bupati),
                    _buildRow('Luas Wilayah', '${kabupaten.luasWilayah} km²'),
                    _buildRow('Jumlah Penduduk', '${kabupaten.jumlahPenduduk} Jiwa'),
                    _buildRow('Jumlah Kecamatan', '${kabupaten.jumlahKecamatan}'),
                    _buildRow('Jumlah Kelurahan', '${kabupaten.jumlahKelurahan}'),
                    _buildRow('Jumlah Desa', '${kabupaten.jumlahDesa}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.open_in_browser),
              label: const Text('Kunjungi Website Resmi'),
              onPressed: () => _launchWebsite(kabupaten.linkOfficial),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Flexible(child: Text(value, textAlign: TextAlign.right)),
        ],
      ),
    );
  }
}