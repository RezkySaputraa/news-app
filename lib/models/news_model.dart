class News {
  final String id;
  final String title;
  final String content;
  final String image_url;
  final String category;
  final String author;
  final String createdAt;

  News({
    required this.id,
    required this.title,
    required this.content,
    required this.image_url,
    required this.category,
    required this.author,
    required this.createdAt
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'],
      title: json['title'] ?? "",
      content: json['content'] ?? "",
      image_url: json['image_url'] ?? "",
      category: json['category'] ?? "",
      author: json['author'] ?? "",
      createdAt: json['createdAt'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'image_url': image_url,
      'category': category,
      'author': author,
      'createdAt': createdAt
    };
  }
}