import 'package:flutter/material.dart';
import 'package:smartlibrary/database/db_helper.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen>
    with SingleTickerProviderStateMixin {
  List<Map<String, dynamic>> dipinjam = [];
  List<Map<String, dynamic>> selesai = [];

  @override
  void initState() {
    super.initState();
    loadRiwayat();
  }

  Future<void> loadRiwayat() async {
    final db = await DBHelper.database();

    final dataDipinjam = await db.query(
      'peminjaman',
      where: 'status = ?',
      whereArgs: ['Dipinjam'],
      orderBy: 'id DESC',
    );

    final dataSelesai = await db.query(
      'peminjaman',
      where: 'status = ?',
      whereArgs: ['Kembali'],
      orderBy: 'id DESC',
    );

    setState(() {
      dipinjam = dataDipinjam;
      selesai = dataSelesai;
    });
  }

  Widget buildList(List<Map<String, dynamic>> dataList, bool isSelesai) {
    if (dataList.isEmpty) {
      return Center(
        child: Text(
          isSelesai
              ? "Belum ada riwayat selesai"
              : "Tidak ada buku yang sedang dipinjam",
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: dataList.length,
      itemBuilder: (context, index) {
        final data = dataList[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 15),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    data['gambar'] ?? 'assets/images/book.png',
                    width: 70,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data['judul_buku'] ?? '',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        data['penulis'] ?? '',
                        style: TextStyle(color: Colors.grey[600]),
                      ),

                      const SizedBox(height: 8),

                      Text("Peminjam: ${data['nama'] ?? '-'}"),

                      const SizedBox(height: 5),

                      Text("Pinjam: ${data['tanggal_pinjam'] ?? '-'}"),

                      const SizedBox(height: 5),

                      Text("Kembali: ${data['tanggal_kembali'] ?? '-'}"),

                      const SizedBox(height: 10),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: isSelesai
                              ? Colors.green.shade100
                              : Colors.orange.shade100,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          data['status'] ?? '',
                          style: TextStyle(
                            color: isSelesai ? Colors.green : Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: const Text(
            "Riwayat Peminjaman",
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(text: "Sedang Dipinjam"),
              Tab(text: "Riwayat Selesai"),
            ],
          ),
        ),
        body: TabBarView(
          children: [buildList(dipinjam, false), buildList(selesai, true)],
        ),
      ),
    );
  }
}
