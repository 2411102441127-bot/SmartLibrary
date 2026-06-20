import 'package:flutter/material.dart';
import 'package:smartlibrary/database/db_helper.dart';

class PeminjamanScreen extends StatefulWidget {

  final String judul;
  final String penulis;
  final String gambar;

  const PeminjamanScreen({
    super.key,
    required this.judul,
    required this.penulis,
    required this.gambar,

});

  @override
  State<PeminjamanScreen> createState() => _PeminjamanScreenState();
}

class _PeminjamanScreenState extends State<PeminjamanScreen> {
  final TextEditingController namaController = TextEditingController(
    text: "Budi Santoso",
  );

  final TextEditingController nimController = TextEditingController(
    text: "2022001",
  );

  DateTime tanggalPinjam = DateTime.now();
  DateTime tanggalJatuhTempo = DateTime.now().add(const Duration(days: 14));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Peminjaman Buku"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Card Buku
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Image.asset(widget.gambar, width: 80, height: 100),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.judul,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(widget.penulis),
                          SizedBox(height: 5),
                          Text("Stok Tersedia : 3"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Informasi Peminjam",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: "Nama Peminjam",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: nimController,
              decoration: const InputDecoration(
                labelText: "NIM / ID Anggota",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.badge),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
  readOnly: true,
  controller: TextEditingController(
    text:
        "${tanggalPinjam.day}-${tanggalPinjam.month}-${tanggalPinjam.year}",
  ),
  decoration: const InputDecoration(
    labelText: "Tanggal Pinjam",
    border: OutlineInputBorder(),
    prefixIcon: Icon(Icons.calendar_today),
  ),
),

            const SizedBox(height: 15),

            TextField(
  readOnly: true,
  controller: TextEditingController(
    text:
        "${tanggalJatuhTempo.day}-${tanggalJatuhTempo.month}-${tanggalJatuhTempo.year}",
  ),
  decoration: const InputDecoration(
    labelText: "Tanggal Jatuh Tempo",
    border: OutlineInputBorder(),
    prefixIcon: Icon(Icons.calendar_today),
  ),
),

            const SizedBox(height: 15),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Batas peminjaman maksimal 14 hari. Harap kembalikan buku tepat waktu.",
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: () async {
                  final db = await DBHelper.database();

                  await db.insert('peminjaman', {
  'nama': namaController.text,
  'judul_buku': widget.judul,
  'penulis': widget.penulis,
  'gambar': widget.gambar,
  'tanggal_pinjam':
      "${tanggalPinjam.day}-${tanggalPinjam.month}-${tanggalPinjam.year}",
  'tanggal_kembali':
      "${tanggalJatuhTempo.day}-${tanggalJatuhTempo.month}-${tanggalJatuhTempo.year}",
  'status': 'Dipinjam',
});

                 ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                  content: Text("Peminjaman berhasil dikonfirmasi"),
                 ),
                );

                 Navigator.pop(context);
                },

                child: const Text(
                  "KONFIRMASI PINJAM",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
