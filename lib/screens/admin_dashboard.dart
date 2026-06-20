import 'package:flutter/material.dart';
import 'books/book_list_screen.dart';
import 'Peminjaman/data_peminjaman_screen.dart';
import 'history/history_screen.dart';
import 'package:smartlibrary/database/db_helper.dart';
import 'kelola_anggota_screen.dart';
import 'laporan_screen.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int totalBuku = 0;
  int totalAnggota = 0;
  int totalDipinjam = 0;
  int totalKembali = 0;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Dashboard Admin"),
        backgroundColor: Colors.green,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Halo, Admin!",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 5),

              const Text(
                "Kelola data perpustakaan dengan mudah",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 20),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.6,
                children: [
                  DashboardCard(
                    title: "Total Buku",
                    value: totalBuku.toString(),
                    icon: Icons.menu_book,
                  ),
                  DashboardCard(
                    title: "Anggota",
                    value: totalAnggota.toString(),
                    icon: Icons.people,
                  ),
                  DashboardCard(
                    title: "Dipinjam",
                    value: totalDipinjam.toString(),
                    icon: Icons.assignment,
                  ),
                  DashboardCard(
                    title: "Kembali",
                    value: totalKembali.toString(),
                    icon: Icons.assignment_return,
                  ),
                ],
              ),

              const SizedBox(height: 25),

              const Text(
                "Menu Admin",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.4,
                children: [
                  MenuButton(
                    icon: Icons.menu_book,
                    title: "Kelola Buku",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const BookListScreen(isAdmin: true),
                        ),
                      );
                    },
                  ),

                  MenuButton(
                    icon: Icons.assignment,
                    title: "Peminjaman",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DataPeminjamanScreen(),
                        ),
                      );
                    },
                  ),

                  MenuButton(
                    icon: Icons.history,
                    title: "Riwayat",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HistoryScreen(),
                        ),
                      );
                    },
                  ),

                  MenuButton(
                    icon: Icons.people,
                    title: "Kelola Anggota",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const KelolaAnggotaScreen(),
                        ),
                      );
                    },
                  ),

                  MenuButton(
                    icon: Icons.bar_chart,
                    title: "Laporan",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LaporanScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const DashboardCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.green, size: 24),

            const SizedBox(height: 5),

            Text(
              value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            Text(title, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class MenuButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const MenuButton({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28, color: Colors.green),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}
