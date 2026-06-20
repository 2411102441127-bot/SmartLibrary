import 'package:flutter/material.dart';
import 'package:smartlibrary/database/db_helper.dart';

class KelolaAnggotaScreen extends StatefulWidget {
  const KelolaAnggotaScreen({super.key});

  @override
  State<KelolaAnggotaScreen> createState() => _KelolaAnggotaScreenState();
}

class _KelolaAnggotaScreenState extends State<KelolaAnggotaScreen> {
  List<Map<String, dynamic>> anggota = [];

  @override
  void initState() {
    super.initState();
    loadAnggota();
  }

  Future<void> loadAnggota() async {
    final db = await DBHelper.database();

    final data = await db.query(
      'users',
      where: 'role = ?',
      whereArgs: ['user'],
    );

    setState(() {
      anggota = data;
    });
  }

  Future<void> hapusAnggota(int id) async {
    final db = await DBHelper.database();

    await db.delete(
      'users',
      where: 'id = ?',
      whereArgs: [id],
    );

    loadAnggota();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kelola Anggota"),
        backgroundColor: Colors.green,
      ),
      body: anggota.isEmpty
          ? const Center(
              child: Text("Belum ada anggota"),
            )
          : ListView.builder(
              itemCount: anggota.length,
              itemBuilder: (context, index) {
                final item = anggota[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.person),
                    ),
                    title: Text(
                      item['username'] ?? '',
                    ),
                    subtitle: Text(
                      item['email'] ?? '',
                    ),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        hapusAnggota(item['id']);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
