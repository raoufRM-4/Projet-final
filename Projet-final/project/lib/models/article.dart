class Article {
  final String id;
  final String title;
  final String category;
  final int readTimeMinutes;
  final String iconEmoji;
  final List<String> paragraphs;
  bool isLiked;

  Article({
    required this.id,
    required this.title,
    required this.category,
    required this.readTimeMinutes,
    required this.iconEmoji,
    required this.paragraphs,
    this.isLiked = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'readTimeMinutes': readTimeMinutes,
        'iconEmoji': iconEmoji,
        'paragraphs': paragraphs,
        'isLiked': isLiked,
      };

  factory Article.fromJson(Map<String, dynamic> json) => Article(
        id: json['id'],
        title: json['title'],
        category: json['category'],
        readTimeMinutes: json['readTimeMinutes'],
        iconEmoji: json['iconEmoji'],
        paragraphs: List<String>.from(json['paragraphs']),
        isLiked: json['isLiked'] ?? false,
      );
}