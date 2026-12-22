# balkhash_taste

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
# ECO-TASTE
Eco gastronomic tourism mobile application

## Локальная настройка Firebase

Для сборки используйте свой проект Firebase. В репозитории нет клиентских ключей и сгенерированных файлов конфигурации. Если вы обновляете старую копию, сначала сохраните рабочие настройки вне репозитория.

1. Установите Flutter, Firebase CLI и FlutterFire CLI. Войдите в Firebase CLI под аккаунтом с доступом к проекту.
2. Из корня проекта выполните следующие команды. В интерактивном меню выберите нужный проект и платформы.

```sh
flutter pub get
flutterfire configure
flutter analyze
flutter test
```

Проверьте наличие `lib/firebase_options.dart` и для Android файла `android/app/google-services.json`. Если файл Android отсутствует, скачайте его из настроек своего приложения Firebase. Для входа через Google проверьте настройки провайдера и отпечатки сертификатов. После настройки выполните `flutter run`.

Сгенерированные настройки исключены из Git. Для CI создавайте их перед сборкой. Не помещайте ключи сервисных аккаунтов или серверные токены в мобильное приложение, включая assets и параметры сборки.

## Доступ и данные пользователей

- Админка отображается только при наличии логического признака `admin: true` в ID-токене. Назначайте его через Firebase Admin SDK в доверенной среде, сохраняя существующие claims. После назначения войдите заново.
- Проверьте правила Cloud Firestore и Storage в используемом проекте. Для административных операций необходима серверная проверка полномочий. Ограничьте доступ к избранному владельцем. Учтите, что приложение поддерживает анонимный вход.
- Новые отзывы используют нейтральную подпись. Поле `userId` сохранено для проверки владельца. Если отзывы общедоступны, учтите видимость этого поля. Проверьте и обезличьте старые значения `userName` в коллекциях комментариев к местам и ресторанам. Изменения приложения не удаляют данные с сервера.
- Проверьте ограничения клиентских ключей в Google Cloud, разрешённые API и квоты. При наличии действующих секретов в прежних коммитах отзовите их у поставщика. Не добавляйте локальные настройки через `git add -f`.
