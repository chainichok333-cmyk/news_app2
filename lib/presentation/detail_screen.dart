import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/article.dart';
import 'widgets.dart';

class DetailScreen extends StatefulWidget {
  final Article preview;
  const DetailScreen(this.preview, {super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late Future<Article> _future = _load();

  Future<Article> _load() =>
      context.read<ArticleRepository>().getById(widget.preview.id);

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Подробности'),
          actions: [FavoriteButton(widget.preview)],
        ),
        body: FutureBuilder<Article>(
          future: _future,
          builder: (context, s) {
            if (s.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (s.hasError) {
              return ErrorView(onRetry: () {
                setState(() {
                  _future = _load();
                });
              });
            }
            final a = s.data!;
            final style = Theme.of(context).textTheme;
            return ListView(padding: const EdgeInsets.all(16), children: [
              netImage(a.image, height: 320),
              const SizedBox(height: 16),
              Text(a.title, style: style.headlineSmall),
              const SizedBox(height: 8),
              Text('Источник: ${a.source}'),
              Text('Дата: ${a.date}'),
              const SizedBox(height: 16),
              Text(a.text, style: style.bodyLarge),
            ]);
          },
        ),
      );
}
