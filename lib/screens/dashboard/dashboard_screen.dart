import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text("Back", style: TextStyle(color: Colors.black)),
        ),

        actions: const [
          Padding(
            padding: EdgeInsets.all(12),
            child: Text("Filter", style: TextStyle(color: Colors.green)),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                "Halo, Pengguna!\nSelamat datang di SmartLibrary",
                style: TextStyle(color: Colors.white),
              ),
            ),

            // KOTAK KELOLA
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/books');
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Text(
                        "Kelola Peminjaman buku dengan mudah dan cepat",
                      ),
                    ),

                    Image.asset(
                      'assets/images/book_stuck.png',
                      width: 30,
                      height: 30,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Padding(
              padding: EdgeInsets.only(left: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Menu Utama",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // MENU
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Card(
                    child: ListTile(
                      leading: Image.asset(
                        'assets/images/open_book.png',
                        width: 30,
                        height: 30,
                      ),

                      title: const Text("Daftar Buku"),

                      subtitle: const Text("Lihat koleksi buku yang tersedia"),

                      onTap: () {
                        Navigator.pushNamed(context, '/books');
                      },
                    ),
                  ),

                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.history, color: Colors.green),

                      title: const Text("Riwayat Peminjaman"),

                      subtitle: const Text(
                        "Lihat riwayat buku yang pernah dipinjam",
                      ),

                      onTap: () {
                        Navigator.pushNamed(context, '/history');
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // NAVBAR BAWAH
      bottomNavigationBar: Container(
        height: 80,

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),

          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,

          children: [
            _buildNavItem(context, Icons.home, "Dashboard", true, '/dashboard'),

            _buildNavItem(
              context,
              Icons.menu_book,
              "Daftar Buku",
              false,
              '/books',
            ),

            _buildNavItem(context, Icons.history, "Riwayat", false, '/history'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    IconData icon,
    String label,
    bool isActive,
    String route,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, route);
      },

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Icon(icon, color: isActive ? Colors.green : Colors.grey, size: 28),

          const SizedBox(height: 5),

          Text(
            label,

            style: TextStyle(
              color: isActive ? Colors.green : Colors.grey,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
