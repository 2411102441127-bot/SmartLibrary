import 'package:flutter/material.dart';
import '../../database/db_helper.dart';

class EditBookScreen extends StatefulWidget {
  final Map<String, dynamic> book;

  const EditBookScreen({super.key, required this.book});

  @override
  State<EditBookScreen> createState() => _EditBookScreenState();
}

class _EditBookScreenState extends State<EditBookScreen> {
  late TextEditingController titleController;
  late TextEditingController authorController;
  late TextEditingController categoryController;
  late TextEditingController publisherController;
  late TextEditingController yearController;
  late TextEditingController stockController;
  late TextEditingController descriptionController;

  String selectedImage = "";

  final List<String> imageList = [
    "assets/images/Android.png",
    "assets/images/Basis data.png",
    "assets/images/Dasar-dasar.png",
    "assets/images/Pengantar.png",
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

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(text: widget.book["title"] ?? "");

    authorController = TextEditingController(text: widget.book["author"] ?? "");

    categoryController = TextEditingController(
      text: widget.book["category"] ?? "",
    );

    publisherController = TextEditingController(
      text: widget.book["publisher"] ?? "",
    );

    yearController = TextEditingController(
      text: widget.book["year"]?.toString() ?? "",
    );

    stockController = TextEditingController(
      text: widget.book["stock"]?.toString() ?? "",
    );

    descriptionController = TextEditingController(
      text: widget.book["description"] ?? "",
    );

    selectedImage = widget.book["image"] ?? imageList.first;
  }

  Future<void> updateBook() async {
    await DBHelper.updateBook(
      id: widget.book["id"],
      title: titleController.text,
      author: authorController.text,
      category: categoryController.text,
      publisher: publisherController.text,
      year: int.tryParse(yearController.text) ?? 0,
      stock: int.tryParse(stockController.text) ?? 0,
      description: descriptionController.text,
      image: selectedImage,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Buku berhasil diperbarui")));

    Navigator.pop(context, true);
  }

  Widget buildTextField(
    TextEditingController controller,
    String label, {
    TextInputType keyboard = TextInputType.text,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: keyboard,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Buku"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset(selectedImage, height: 180),

            const SizedBox(height: 15),

            DropdownButtonFormField<String>(
              value: selectedImage,
              decoration: const InputDecoration(
                labelText: "Pilih Cover",
                border: OutlineInputBorder(),
              ),
              items: imageList.map((image) {
                return DropdownMenuItem(
                  value: image,
                  child: Text(image.split("/").last),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedImage = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            buildTextField(titleController, "Judul Buku"),

            buildTextField(authorController, "Penulis"),

            buildTextField(categoryController, "Kategori"),

            buildTextField(publisherController, "Penerbit"),

            buildTextField(
              yearController,
              "Tahun Terbit",
              keyboard: TextInputType.number,
            ),

            buildTextField(
              stockController,
              "Stok",
              keyboard: TextInputType.number,
            ),

            buildTextField(descriptionController, "Deskripsi", maxLines: 4),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: updateBook,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: const Text(
                  "UPDATE",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
