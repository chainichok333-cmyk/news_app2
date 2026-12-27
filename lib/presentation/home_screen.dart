import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'favorites_screen.dart';
import 'news_bloc.dart';
import 'widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<NewsBloc>();
    return Scaffold(
      appBar: AppBar(title: const Text('Новости космоса'), actions: [
        IconButton(
          tooltip: 'Обновить',
          icon: const Icon(Icons.refresh),
          onPressed: () => bloc.add(NewsRequested()),
        ),
        IconButton(
          tooltip: 'Избранное',
          icon: const Icon(Icons.favorite),
          onPressed: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const FavoritesScreen())),
        ),
      ]),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            decoration: const InputDecoration(
              hintText: 'Поиск по названию',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (v) => bloc.add(NewsSearched(v)),
          ),
        ),
        Expanded(
          child: BlocBuilder<NewsBloc, NewsState>(
            builder: (context, state) {
              if (state.loading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state.error) {
                return ErrorView(onRetry: () => bloc.add(NewsRequested()));
              }
              final list = state.visible;
              if (list.isEmpty) {
                return const Center(child: Text('Ничего не найдено'));
              }
              return ListView.builder(
                itemCount: list.length,
                itemBuilder: (_, i) => ArticleTile(list[i]),
              );
            },
          ),
        ),
      ]),
    );
  }
}
