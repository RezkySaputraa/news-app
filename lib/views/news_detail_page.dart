import 'package:flutter/material.dart';
import '../models/news_model.dart';

class NewsDetailPage extends StatelessWidget {
  final News news;
  const NewsDetailPage({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          news.title,
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar utama
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Image.network(
                    news.image_url,
                    width: double.infinity,
                    height: 220,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.image_not_supported, size: 100),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Title
              Text(
                news.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),

              // Category chip
              Wrap(
                spacing: 8,
                children: [
                  Chip(
                    label: Text(news.category),
                    backgroundColor: Colors.blue.shade100,
                  ),
                  Chip(
                    label: Text(news.author),
                    backgroundColor: Colors.green.shade100,
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Tanggal dibuat dengan icon
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    news.createdAt,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(thickness: 1),

              // Konten berita
              const SizedBox(height: 16),
              Text(
                news.content,
                style: const TextStyle(fontSize: 16, height: 1.6),
              ),

              // Bisa tambahkan gambar inline lain jika ada
              // SizedBox(height: 16),
              // Image.network(news.image_url),
            ],
          ),
        ),
      ),
    );
  }
}