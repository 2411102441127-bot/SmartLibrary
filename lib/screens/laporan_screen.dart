import 'package:flutter/material.dart';
import 'package:smartlibrary/database/db_helper.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class LaporanScreen extends StatefulWidget {
  const LaporanScreen({super.key});

  @override
  State<LaporanScreen> createState() => _LaporanScreenState();
}

class _LaporanScreenState extends State<LaporanScreen> {
  int totalBuku = 0;
  int totalAnggota = 0;
  int totalDipinjam = 0;
  int totalKembali = 0;

  @override
  void initState() {
    super.initState();
    loadLaporan();
  }

  Future<void> loadLaporan() async {
    final db = await DBHelper.database();

    final buku = await db.rawQuery('SELECT COUNT(*) as total FROM books');

    final anggota = await db.rawQuery(
      "SELECT COUNT(*) as total FROM users WHERE role='user'",
    );

    final dipinjam = await db.rawQuery(
      "SELECT COUNT(*) as total FROM peminjaman WHERE status='Dipinjam'",
    );

    final kembali = await db.rawQuery(
      "SELECT COUNT(*) as total FROM peminjaman WHERE status='Kembali'",
    );

    setState(() {
      totalBuku = buku.first['total'] as int;
      totalAnggota = anggota.first['total'] as int;
      totalDipinjam = dipinjam.first['total'] as int;
      totalKembali = kembali.first['total'] as int;
    });
  }

  Future<void> cetakLaporan() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) {
          return pw.Padding(
            padding: const pw.EdgeInsets.all(20),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Center(
                  child: pw.Text(
                    'LAPORAN PERPUSTAKAAN',
                    style: pw.TextStyle(
                      fontSize: 22,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),

                pw.SizedBox(height: 30),

                pw.Text(
                  'Ringkasan Data',
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),

                pw.Divider(),

                pw.SizedBox(height: 10),

                pw.Text('Total Buku : $totalBuku'),
                pw.SizedBox(height: 8),

                pw.Text('Total Anggota : $totalAnggota'),
                pw.SizedBox(height: 8),

                pw.Text('Sedang Dipinjam : $totalDipinjam'),
                pw.SizedBox(height: 8),

                pw.Text('Sudah Dikembalikan : $totalKembali'),

                pw.SizedBox(height: 40),

                pw.Text('Dicetak dari Aplikasi Smart Library'),
              ],
            ),
          );
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }

  Widget laporanCard(String title, String value, IconData icon) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Icon(icon, size: 28, color: Colors.green),
            const SizedBox(height: 5),
            Text(
              value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(title),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Laporan Perpustakaan"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              laporanCard("Total Buku", totalBuku.toString(), Icons.menu_book),

              laporanCard(
                "Total Anggota",
                totalAnggota.toString(),
                Icons.people,
              ),

              laporanCard(
                "Sedang Dipinjam",
                totalDipinjam.toString(),
                Icons.assignment,
              ),

              laporanCard(
                "Sudah Dikembalikan",
                totalKembali.toString(),
                Icons.assignment_return,
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: cetakLaporan,
                  icon: const Icon(Icons.print),
                  label: const Text("Cetak Laporan"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
