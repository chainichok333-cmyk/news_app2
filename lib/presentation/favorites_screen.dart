import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/article.dart';
import 'favorites_cubit.dart';
import 'widgets.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Избранное')),
        body: BlocBuilder<FavoritesCubit, List<Article>>(
          builder: (context, items) => items.isEmpty
              ? const Center(child: Text('Нажмите на сердечко, чтобы добавить'))
              : ListView(
                  children: [for (final a in items) ArticleTile(a)]),
        ),
      );
}
