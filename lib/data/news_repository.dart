import 'package:dio/dio.dart';
import '../domain/article.dart';

class NewsRepository implements ArticleRepository {
  final Dio dio;
  NewsRepository(this.dio);

  static const _base = 'https://api.spaceflightnewsapi.net/v4/articles';

  @override
  Future<List<Article>> getAll() async {
    final r = await dio.get<Map<String, dynamic>>('$_base/?limit=30');
    return (r.data!['results'] as List)
        .map((e) => _map(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<Article> getById(int id) async {
    final r = await dio.get<Map<String, dynamic>>('$_base/$id/');
    return _map(r.data!);
  }

  Article _map(Map<String, dynamic> j) => Article(
        id: j['id'] as int,
        title: j['title'] as String,
        image: j['image_url'] as String? ?? '',
        source: j['news_site'] as String,
        date: (j['published_at'] as String).substring(0, 10).split('-').reversed.join('.'),
        text: j['summary'] as String? ?? '',
      );
}
