# Генератор

Простое приложение для генерации случайных колод Clash Royale и Nulls Royale.

## Возможности

- Два режима: **Classic** (официальный Clash Royale) и **Nulls**
- Генерация случайной колоды из 8 карт
- Настройки:
  - Количество зданий
  - Количество заклинаний
  - Количество танков
  - Количество мини-танков
  - Количество винкондишенов
- Кнопка открытия ссылки прямо в игру
- Копирование ссылки

## Как собрать APK через GitHub Actions

1. Создай новый репозиторий на GitHub
2. Загрузи все файлы из этого архива
3. Добавь файл `.github/workflows/build.yml` (пример ниже)
4. После push GitHub Actions соберёт APK

### Пример workflow (`.github/workflows/build.yml`):

```yaml
name: Build APK

on:
  push:
    branches: [ main ]
  workflow_dispatch:

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.24.0'
          channel: 'stable'
      - run: flutter pub get
      - run: flutter build apk --release
      - uses: actions/upload-artifact@v4
        with:
          name: release-apk
          path: build/app/outputs/flutter-apk/app-release.apk
```

После успешной сборки APK можно скачать во вкладке **Actions → Artifacts**.

## Локальная сборка

```bash
flutter pub get
flutter build apk --release
```

APK появится в: `build/app/outputs/flutter-apk/app-release.apk`
