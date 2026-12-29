import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:structure/configure_di.dart';
import 'package:structure/core/app_store/app_store.dart';
import 'package:structure/core/data/local_data/local_data_source.dart';
import 'package:structure/core/local/languages.dart';
import 'package:structure/main.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({SELECTED_LANGUAGE_CODE: 'en', THEME_MODE_INDEX: 1});
    await getIt.reset();
    await configureInjection();
    await initialize();
    localeLanguageList = languagesModels;
    getIt<AppStore>().initial();
  });

  testWidgets('tabs keep their own pages', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    expect(find.byType(BackButton), findsOneWidget);

    await tester.tap(find.byIcon(Icons.settings));
    await tester.pumpAndSettle();
    expect(find.byType(SwitchListTile), findsOneWidget);

    await tester.tap(find.byIcon(Icons.home));
    await tester.pumpAndSettle();
    expect(find.byType(BackButton), findsOneWidget);
  });

  testWidgets('dark mode and language are applied and saved', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.settings));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();
    expect(Theme.of(tester.element(find.byType(SwitchListTile))).brightness, Brightness.dark);
    expect(getIntAsync(THEME_MODE_INDEX), 2);

    await tester.tap(find.text('Arabic'));
    await tester.pumpAndSettle();
    expect(find.text('الوضع الداكن'), findsOneWidget);
    expect(Directionality.of(tester.element(find.byType(SwitchListTile))), TextDirection.rtl);
  });

  test('lists of objects are stored as json', () async {
    final local = getIt<LocalDataSource>();
    await local.cacheList('items', local.toListForCash([{'id': 1}, {'id': 2}]));
    expect(local.convertToListOfObjectFromLocal(local.getList('items'), (json) => json['id']), [1, 2]);
  });
}
