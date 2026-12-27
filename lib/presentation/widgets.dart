import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/article.dart';
import 'detail_screen.dart';
import 'favorites_cubit.dart';

Widget netImage(String url, {double? width, double? height}) => Image.network(
      url,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => SizedBox(
          width: width,
          height: height,
          child: const Icon(Icons.image_not_supported)),
    );

class FavoriteButton extends StatelessWidget {
  final Article article;
  const FavoriteButton(this.article, {super.key});

  @override
  Widget build(BuildContext context) {
    final liked =
        context.watch<FavoritesCubit>().state.any((a) => a.id == article.id);
    return IconButton(
      tooltip: liked ? 'Убрать из избранного' : 'В избранное',
      icon: Icon(liked ? Icons.favorite : Icons.favorite_border),
      onPressed: () => context.read<FavoritesCubit>().toggle(article),
    );
  }
}

class ArticleTile extends StatelessWidget {
  final Article article;
  const ArticleTile(this.article, {super.key});

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: ListTile(
          contentPadding: const EdgeInsets.all(8),
          leading: netImage(article.image, width: 72, height: 72),
          title:
              Text(article.title, maxLines: 2, overflow: TextOverflow.ellipsis),
          subtitle: Text('${article.source}\n${article.date}'),
          trailing: FavoriteButton(article),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DetailScreen(article)),
          ),
        ),
      );
}

class ErrorView extends StatelessWidget {
  final VoidCallback onRetry;
  const ErrorView({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) => Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('Не удалось загрузить. Проверьте интернет.'),
          const SizedBox(height: 12),
          FilledButton(onPressed: onRetry, child: const Text('Повторить')),
        ]),
      );
}
