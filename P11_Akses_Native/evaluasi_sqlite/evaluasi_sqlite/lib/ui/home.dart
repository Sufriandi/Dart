import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import '../helpers/dbhelper.dart';
import '../models/kabupaten.dart';
import 'entryform.dart';
import 'detail.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _count = 0;
  List<Kabupaten> _kabList = [];

  @override
  void initState() {
    super.initState();
    updateListView();
  }

  void updateListView() {
    final Future<Database> dbFuture = DbHelper.db();
    dbFuture.then((database) {
      Future<List<Kabupaten>> listFuture = DbHelper.getKabupatenList();
      listFuture.then((kabList) {
        setState(() {
          _kabList = kabList;
          _count = kabList.length;
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kabupaten & Kota di Riau'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: _count == 0
          ? const Center(child: Text('Belum ada data. Tekan tombol + untuk menambah.'))
          : ListView.builder(
              itemCount: _count,
              itemBuilder: (context, index) {
                final kab = _kabList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: kab.logoUrl.isNotEmpty
                        ? Image.network(kab.logoUrl, width: 40, errorBuilder: (_, __, ___) => const Icon(Icons.map))
                        : const Icon(Icons.map),
                    title: Text(kab.nama, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('Pusat Pemerintahan: ${kab.pusatPemerintahan}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.grey),
                      onPressed: () async {
                        await DbHelper.delete(kab.id!);
                        updateListView();
                      },
                    ),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(kabupaten: kab)));
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          var result = await Navigator.push(context, MaterialPageRoute(builder: (_) => const EntryForm()));
          if (result != null) updateListView();
        },
      ),
    );
  }
}