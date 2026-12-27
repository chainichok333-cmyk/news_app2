import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data/news_repository.dart';
import 'data/prefs_favorites.dart';
import 'domain/article.dart';
import 'presentation/favorites_cubit.dart';
import 'presentation/home_screen.dart';
import 'presentation/news_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final ArticleRepository repo = NewsRepository(Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
  )));

  runApp(RepositoryProvider<ArticleRepository>.value(
    value: repo,
    child: MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => NewsBloc(repo)..add(NewsRequested())),
        BlocProvider(
            create: (_) =>
                FavoritesCubit(PrefsFavorites(prefs, 'favorites'))),
      ],
      child: MaterialApp(
        title: 'Новости космоса',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: const Color(0xFF1F4E9A),
          brightness: Brightness.dark,
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    ),
  ));
}
