import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/article.dart';

sealed class NewsEvent {}

class NewsRequested extends NewsEvent {}

class NewsSearched extends NewsEvent {
  final String query;
  NewsSearched(this.query);
}

class NewsState {
  final List<Article> all;
  final String query;
  final bool loading, error;
  const NewsState(
      {this.all = const [],
      this.query = '',
      this.loading = false,
      this.error = false});

  List<Article> get visible => all
      .where((a) => a.title.toLowerCase().contains(query.toLowerCase()))
      .toList();

  NewsState copyWith(
          {List<Article>? all, String? query, bool? loading, bool? error}) =>
      NewsState(
        all: all ?? this.all,
        query: query ?? this.query,
        loading: loading ?? this.loading,
        error: error ?? this.error,
      );
}

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  NewsBloc(ArticleRepository repo) : super(const NewsState()) {
    on<NewsRequested>((event, emit) async {
      emit(state.copyWith(loading: true, error: false));
      try {
        final items = await repo.getAll();
        emit(state.copyWith(all: items, loading: false));
      } catch (_) {
        emit(state.copyWith(loading: false, error: true));
      }
    });
    on<NewsSearched>(
        (event, emit) => emit(state.copyWith(query: event.query)));
  }
}
