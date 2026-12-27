# Новости космоса
Финальный проект, вариант 5 (Новости).

API: https://api.spaceflightnewsapi.net/v4/articles/ (Dio).
Состояние: BLoC и Cubit. Избранное: SharedPreferences. Есть поиск по названию.
Слои: `lib/domain`, `lib/data`, `lib/presentation`.

## Запуск
    flutter create --project-name news_app .
    flutter pub get
    flutter run

Для release APK добавьте разрешение INTERNET в android/app/src/main/AndroidManifest.xml.
