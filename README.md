# Reusable Structure

Starting point for Flutter apps. Language, theme, storage, requests and navigation are ready, so a new app begins with its first feature.

![Flutter](https://img.shields.io/badge/Flutter-3.44-02569B)

## What is included

| | Where | |
|---|---|---|
| Tabs | `core/bottom_navigation_bar` | every tab has its own navigator and keeps its pages |
| Language | `core/local` | English and Arabic with right to left layout, changes without restart |
| Theme | `app_theme.dart`, `core/app_store` | light and dark, the choice is saved |
| Requests | `core/data/remote_data` | HTTP client with headers, token and one error type per status code |
| Storage | `core/data/local_data` | save values, objects and lists of objects |
| Dependencies | `configure_di.dart` | registered in get_it |
| Widgets | `common` | gradients, page transitions, dashed lines, clippers and more |

## Start a new app

```bash
git clone https://github.com/BaselAlbadish/Reusable-structure my_app
cd my_app
flutter pub get
flutter run
```

1. Write the entities.
2. Add a folder in `lib/features` and start with the requests. Not everything has to be saved on the device, so local storage comes later.
3. Add the page to the tabs in `main.dart`:

```dart
App(tabs: [
  TabItem(title: language.home, icon: Icons.home, page: const HomePage()),
  TabItem(title: language.settings, icon: Icons.settings, page: const SettingsPage()),
])
```

4. Change the colors in `core/values/colors.dart` and the address of the server in `core/values/constant.dart`.

For a new language, extend `BaseLanguage` like in `language_ar.dart` and add it to the list in `languages.dart`. The compiler shows every text that is still missing.

`flutter test` checks the tabs, the saved theme, the change to Arabic and the storage of lists.

## Credits

The widgets in `lib/common` come from [Wonderous](https://github.com/gskinnerTeam/flutter-wonderous-app) by gskinner, MIT license, see `lib/common/LICENSE`. The app uses helpers of the `nb_utils` package.
