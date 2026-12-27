class Article {
  final int id;
  final String title, image, source, date, text;

  const Article({
    required this.id,
    required this.title,
    required this.image,
    required this.source,
    required this.date,
    required this.text,
  });

  factory Article.fromJson(Map<String, dynamic> j) => Article(
        id: j['id'] as int,
        title: j['title'] as String,
        image: j['image'] as String,
        source: j['source'] as String,
        date: j['date'] as String,
        text: j['text'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'image': image,
        'source': source,
        'date': date,
        'text': text,
      };
}

abstract class ArticleRepository {
  Future<List<Article>> getAll();
  Future<Article> getById(int id);
}

abstract class FavoritesRepository {
  List<Article> load();
  Future<void> save(List<Article> items);
}
