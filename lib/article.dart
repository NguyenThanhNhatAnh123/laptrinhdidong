class Article {
  final String? title;
  final String? description;
  final String? urlToImage;
  final String? content;
  final String? url;

  Article({
    this.title,
    this.description,
    this.urlToImage,
    this.content,
    this.url,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'Không có tiêu đề',
      description: json['description'] ?? 'Không có mô tả',
      urlToImage: json['urlToImage'],
      content: json['content'] ?? 'Không có nội dung chi tiết',
      url: json['url'],
    );
  }
}
