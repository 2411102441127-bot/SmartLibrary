import 'package:flutter/material.dart';
import 'package:smartlibrary/database/db_helper.dart';

class DataPeminjamanScreen extends StatefulWidget {
  const DataPeminjamanScreen({super.key});

  @override
  State<DataPeminjamanScreen> createState() => _DataPeminjamanScreenState();
}

class _DataPeminjamanScreenState extends State<DataPeminjamanScreen> {
  List<Map<String, dynamic>> peminjaman = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final db = await DBHelper.database();

    final data = await db.query('peminjaman', orderBy: 'id DESC');

    setState(() {
      peminjaman = data;
    });
  }

  Future<void> kembalikanBuku(int id) async {
    final db = await DBHelper.database();

    await db.update(
      'peminjaman',
      {'status': 'Kembali'},
      where: 'id = ?',
      whereArgs: [id],
    );

    await loadData();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Buku berhasil dikembalikan')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Data Peminjaman"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: peminjaman.isEmpty
          ? const Center(
              child: Text(
                "Belum ada data peminjaman",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: peminjaman.length,
              itemBuilder: (context, index) {
                final data = peminjaman[index];

                Color statusColor = Colors.orange;

                if (data['status'] == 'Kembali') {
                  statusColor = Colors.green;
                } else if (data['status'] == 'Terlambat') {
                  statusColor = Colors.red;
                }

                return Card(
                  elevation: 5,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['judul_buku'] ?? '',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.indigo,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Row(
                          children: [
                            const Icon(
                              Icons.person,
                              size: 18,
                              color: Colors.blueGrey,
                            ),
                            const SizedBox(width: 6),
                            Expanded(child: Text(data['nama'] ?? '')),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Row(
                          children: [
                            const Icon(
                              Icons.calendar_today,
                              size: 18,
                              color: Colors.green,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text("Pinjam : ${data['tanggal_pinjam']}"),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Row(
                          children: [
                            const Icon(
                              Icons.event_available,
                              size: 18,
                              color: Colors.red,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                "Kembali : ${data['tanggal_kembali']}",
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: statusColor.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            data['status'] ?? '',
                            style: TextStyle(
                              color: statusColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        if (data['status'] == 'Dipinjam')
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                kembalikanBuku(data['id']);
                              },
                              icon: const Icon(Icons.assignment_return),
                              label: const Text("Kembalikan Buku"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
