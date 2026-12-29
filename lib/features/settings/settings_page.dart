import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:structure/configure_di.dart';
import 'package:structure/core/app_store/app_store.dart';
import 'package:structure/core/local/languages.dart';
import 'package:structure/core/logic/global_bloc.dart';
import 'package:structure/main.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final store = getIt<AppStore>();
    final bloc = context.watch<GlobalBloc>();
    return Scaffold(
      appBar: AppBar(title: Text(language.settings)),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text(language.darkMode),
            value: store.isDarkMode,
            onChanged: (dark) async {
              await store.setDarkMode(dark ? 2 : 1);
              bloc.add(ThemeChanged(dark));
            },
          ),
          for (final item in languagesModels)
            ListTile(
              leading: Image.asset(item.flag!, width: 28),
              title: Text(item.name!),
              trailing: item.languageCode == store.selectedLanguageCode ? const Icon(Icons.check) : null,
              onTap: () async {
                await store.setLanguage(item.languageCode!);
                bloc.add(LanguageChanged(item.languageCode!));
              },
            ),
        ],
      ),
    );
  }
}
