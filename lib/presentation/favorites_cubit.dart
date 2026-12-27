import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/article.dart';

class FavoritesCubit extends Cubit<List<Article>> {
  final FavoritesRepository repo;
  FavoritesCubit(this.repo) : super(repo.load());

  Future<void> toggle(Article article) async {
    final items = state.any((a) => a.id == article.id)
        ? state.where((a) => a.id != article.id).toList()
        : [...state, article];
    emit(items);
    await repo.save(items);
  }
}
