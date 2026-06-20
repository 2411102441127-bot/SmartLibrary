import 'package:flutter/material.dart';
import 'package:smartlibrary/database/db_helper.dart';

class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final titleController = TextEditingController();
  final authorController = TextEditingController();
  final categoryController = TextEditingController();
  final stockController = TextEditingController();

  final yearController = TextEditingController();
  final publisherController = TextEditingController();
  final descriptionController = TextEditingController();
  final languageController = TextEditingController();
  final pagesController = TextEditingController();
  final isbnController = TextEditingController();

  String selectedImage = 'assets/images/Android.png';

  final List<String> imageList = [
    'assets/images/Android.png',
    'assets/images/Basis data.png',
    'assets/images/Dasar-dasar.png',
    'assets/images/Pengantar.png',
    'assets/images/Dasar-dasar Network Planning.png',
    'assets/images/Anatomi dan fisiologi.png',
    'assets/images/Dasar-dasar.png',
    'assets/images/harus bisa.png',
    'assets/images/keperawatan jiwa.png',
    'assets/images/Kesehatan Lingkungan.png',
    'assets/images/managemen & analisis.png',
    'assets/images/Metode penelitian bisnis.png',
    'assets/images/Metode Penelitian.png',
    'assets/images/Strategi.png',
  ];

  Future<void> saveBook() async {
    if (titleController.text.isEmpty ||
        authorController.text.isEmpty ||
        categoryController.text.isEmpty ||
        stockController.text.isEmpty ||
        yearController.text.isEmpty ||
        publisherController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        languageController.text.isEmpty ||
        pagesController.text.isEmpty ||
        isbnController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Semua data harus diisi")));
      return;
    }

    final db = await DBHelper.database();

    await db.insert('books', {
      'title': titleController.text,
      'author': authorController.text,
      'category': categoryController.text,
      'stock': int.parse(stockController.text),
      'year': yearController.text,
      'publisher': publisherController.text,
      'description': descriptionController.text,
      'language': languageController.text,
      'pages': pagesController.text,
      'isbn': isbnController.text,
      'image': selectedImage,
    });

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Buku berhasil ditambahkan")));

    Navigator.pop(context, true);
  }

  Widget buildField({
    required TextEditingController controller,
    required String label,
    TextInputType type = TextInputType.text,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        keyboardType: type,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text("Tambah Buku"),
        backgroundColor: Colors.green,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buildField(controller: titleController, label: "Judul Buku"),
              buildField(controller: authorController, label: "Penulis"),
              buildField(controller: categoryController, label: "Kategori"),
              buildField(
                controller: stockController,
                label: "Stok",
                type: TextInputType.number,
              ),
              buildField(
                controller: yearController,
                label: "Tahun Terbit",
                type: TextInputType.number,
              ),
              buildField(controller: publisherController, label: "Penerbit"),
              buildField(controller: languageController, label: "Bahasa"),
              buildField(
                controller: pagesController,
                label: "Jumlah Halaman",
                type: TextInputType.number,
              ),
              buildField(controller: isbnController, label: "ISBN"),
              buildField(
                controller: descriptionController,
                label: "Deskripsi",
                maxLines: 4,
              ),

              const SizedBox(height: 10),

              const Text(
                "Pilih Cover Buku",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),

              const SizedBox(height: 10),

              DropdownButtonFormField<String>(
                value: selectedImage,
                decoration: const InputDecoration(border: OutlineInputBorder()),
                items: imageList.map((e) {
                  return DropdownMenuItem(
                    value: e,
                    child: Text(e.split('/').last),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedImage = value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              Center(
                child: Container(
                  width: 130,
                  height: 180,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Image.asset(selectedImage, fit: BoxFit.cover),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: saveBook,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  child: const Text(
                    "SIMPAN",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    authorController.dispose();
    categoryController.dispose();
    stockController.dispose();
    yearController.dispose();
    publisherController.dispose();
    descriptionController.dispose();
    languageController.dispose();
    pagesController.dispose();
    isbnController.dispose();
    super.dispose();
  }
}
