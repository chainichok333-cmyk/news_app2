import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/domain/article.dart';

void main() {
  test('Article сохраняется и читается из JSON', () {
    const a = Article(
        id: 1, title: 't', image: 'i', source: 's', date: 'd', text: 'x');
    expect(Article.fromJson(a.toJson()).toJson(), a.toJson());
  });
}
