# flutter_widgets_ui

## Catálogo Storybook

O catálogo visual dos componentes está em `lib/storybook/catalogo_storybook.dart`.
Em um entrypoint Flutter, use `const CatalogoStorybook()` como widget inicial:

```dart
void main() => runApp(const CatalogoStorybook());
```

Depois de instalar as dependências com `flutter pub get`, execute o catálogo
no Chrome:

```bash
flutter run -d chrome -t lib/storybook/main.dart
```
