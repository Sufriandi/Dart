import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'job.dart';

class JobsListView extends StatelessWidget {
  const JobsListView({super.key});

  Future<List<Job>> _fetchJobs() async {
    // Menggunakan link pilihan kamu yang aktif rill
    final response = await http.get(
      Uri.parse('https://fakestoreapi.com/products'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonResponse = json.decode(response.body) as List<dynamic>;
      return jsonResponse.map<Job>((job) => Job.fromJson(job as Map<String, dynamic>)).toList();
    } else {
      throw Exception('Gagal mengambil data pekerjaan dari API');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Job>>(
      future: _fetchJobs(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Terjadi Kesalahan: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            ),
          );
        } else if (snapshot.hasData) {
          return _jobsListView(snapshot.data!);
        }
        return const Center(child: Text('Tidak ada data'));
      },
    );
  }

  Widget _jobsListView(List<Job> data) {
    return ListView.builder(
      itemCount: data.length,
      itemBuilder: (context, index) {
        return _tile(
          context, 
          data[index].position, 
          data[index].company, 
          Icons.work,
        );
      },
    );
  }

  Widget _tile(BuildContext context, String title, String subtitle, IconData icon) {
    return ListTile(
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 16, // Diperkecil sedikit ke 16 agar teks produk yang panjang tidak berantakan
        ),
      ),
      subtitle: Text(subtitle),
      leading: Icon(
        icon,
        color: Colors.blue[500],
      ),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Anda memilih $title!'),
            duration: const Duration(seconds: 1),
          ),
        );
      },
    );
  }
}