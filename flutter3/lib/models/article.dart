class Article {
  final String title;
  final String description;
  final String urlToImage;
  final String url;
  final String sourceName;

  Article({
    required this.title,
    required this.description,
    required this.urlToImage,
    required this.url,
    required this.sourceName,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'Tiêu đề không có',
      description: json['description'] ?? 'Không có mô tả',
      urlToImage: json['urlToImage'] ?? '',
      url: json['url'] ?? 'https://newsapi.org',
      sourceName: json['source']['name'] ?? 'Nguồn không rõ',
    );
  }
}