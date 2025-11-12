import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/news_controller.dart';
import '../models/news_model.dart';

class NewsFormPage extends StatelessWidget {
  final NewsController controller = Get.find();

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController imageController = TextEditingController();
  final TextEditingController sourceController = TextEditingController();

  NewsFormPage({super.key});

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.grey.shade100,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Berita"),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            elevation: 4,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Judul",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: titleController,
                    decoration: _inputDecoration("Masukkan judul berita"),
                  ),
                  const SizedBox(height: 16),

                  const Text("Deskripsi",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: descriptionController,
                    maxLines: 4,
                    decoration: _inputDecoration("Masukkan deskripsi berita"),
                  ),
                  const SizedBox(height: 16),

                  const Text("URL Gambar",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: imageController,
                    decoration: _inputDecoration("Masukkan URL gambar"),
                  ),
                  const SizedBox(height: 16),

                  const Text("Sumber",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: sourceController,
                    decoration: _inputDecoration("Masukkan sumber berita"),
                  ),
                  const SizedBox(height: 32),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                        if (titleController.text.isEmpty ||
                            descriptionController.text.isEmpty) {
                          Get.snackbar("Gagal",
                              "Judul dan deskripsi tidak boleh kosong",
                              snackPosition: SnackPosition.BOTTOM);
                          return;
                        }

                        final newNews = News(
                          id: DateTime.now()
                              .millisecondsSinceEpoch
                              .toString(),
                          title: titleController.text,
                          content: descriptionController.text,
                          image_url: imageController.text,
                          category: sourceController.text,
                          author: "Admin",
                          createdAt: DateTime.now().toIso8601String(),
                        );

                        controller.addNews(newNews);
                        Get.back();
                        Get.snackbar("Sukses", "Berita berhasil ditambahkan",
                            snackPosition: SnackPosition.BOTTOM);
                      },
                      child: const Text(
                        "Simpan Berita",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
