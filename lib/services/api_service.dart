import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class ApiService {
  final String baseUrl = "https://668fa850c0a7969efd98e9c5.mockapi.io/api/v1";

  Future<List<News>> fetchNews() async {
    final response = await http.get(Uri.parse('$baseUrl/news'));
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => News.fromJson(e)).toList();
    } else {
      throw Exception('Failed toad News');
    }
  }

  Future<void> createNews(News news) async {
    final response = await http.post(
      Uri.parse('$baseUrl/news'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(news.toJson()),
    );
    if (response.statusCode != 201) throw Exception('Gagal menambahkan News');
  }

  Future<void> updateNews(int id, News news) async {
    final response = await http.put(
      Uri.parse('$baseUrl/news/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(news.toJson()),
    );
    if (response.statusCode != 200) throw Exception('Gagal update news');
  }

  Future<void> deleteNews(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/news/$id'));
    if (response.statusCode != 200) throw Exception('Gagal hapus news');
  }
}