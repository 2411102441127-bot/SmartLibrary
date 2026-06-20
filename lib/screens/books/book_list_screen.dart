import 'package:flutter/material.dart';
import 'package:smartlibrary/database/db_helper.dart';
import 'package:smartlibrary/screens/books/book_detail_screen.dart';
import 'package:smartlibrary/screens/books/add_books_screen.dart';
import 'package:smartlibrary/screens/books/edit_books_screen.dart';

class BookListScreen extends StatefulWidget {
  final bool isAdmin;

  const BookListScreen({super.key, this.isAdmin = false});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  List<Map<String, dynamic>> books = [];

  @override
  void initState() {
    super.initState();
    loadBooks();
  }

  Future<void> loadBooks() async {
    final db = await DBHelper.database();
    final data = await db.query('books');

    setState(() {
      books = data;
    });
  }

  Future<void> deleteBook(int id) async {
    final db = await DBHelper.database();

    await db.delete('books', where: 'id = ?', whereArgs: [id]);

    loadBooks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Buku", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.green,

        actions: widget.isAdmin
            ? [
                IconButton(
                  icon: const Icon(Icons.add, color: Colors.white),
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AddBookScreen()),
                    );

                    if (result == true) {
                      loadBooks();
                    }
                  },
                ),
              ]
            : [],
      ),

      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: Image.asset(
                book['image'] ?? 'assets/images/book.png',
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),

              title: Text(book['title'] ?? '-'),

              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(book['author'] ?? '-'),
                  Text("Stok: ${book['stock'] ?? 0}"),
                ],
              ),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BookDetailScreen(book: book),
                  ),
                );
              },

              trailing: widget.isAdmin
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => EditBookScreen(book: book),
                              ),
                            );

                            if (result == true) {
                              loadBooks();
                            }
                          },
                        ),

                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () async {
                            await deleteBook(book['id']);

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Buku berhasil dihapus"),
                              ),
                            );
                          },
                        ),
                      ],
                    )
                  : null,
            ),
          );
        },
      ),
    );
  }
}
