import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pr6/main.dart';

void main() {
  testWidgets('Заставка, регистрация, вход и переходы по каталогу', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Sorting algorithms'), findsOneWidget);
    expect(find.text('Войти'), findsNothing);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Войти'), findsOneWidget);

    await tester.tap(find.text('Нет аккаунта? Зарегистрируйтесь'));
    await tester.pumpAndSettle();
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Семён Иванов');
    await tester.enterText(fields.at(1), 'ivan@example.ru');
    await tester.enterText(fields.at(2), 'Flutter5+');
    await tester.enterText(fields.at(3), 'Flutter5-');
    await tester.tap(find.text('Зарегистрироваться'));
    await tester.pumpAndSettle();
    expect(find.text('Пароли не совпадают'), findsOneWidget);

    await tester.enterText(fields.at(3), 'Flutter5+');
    await tester.tap(find.text('Зарегистрироваться'));
    await tester.pumpAndSettle();
    expect(find.text('Войти'), findsOneWidget);
    expect(find.text('ivan@example.ru'), findsOneWidget);
    await tester.enterText(fields.at(1), 'Flutter5+');
    await tester.tap(find.text('Войти'));
    await tester.pumpAndSettle();

    expect(find.byType(GridView), findsNothing);
    const algorithm = 'Bubble Sort — сортировка пузырьком';
    await tester.ensureVisible(find.text(algorithm));
    await tester.tap(find.text(algorithm));
    await tester.pumpAndSettle();
    expect(find.text(algorithm), findsOneWidget);
    expect(find.byType(BackButton), findsOneWidget);

    await tester.tap(find.text('Профиль'));
    await tester.pumpAndSettle();
    expect(find.text('Семён Иванов'), findsOneWidget);
    await tester.tap(find.text('Главная'));
    await tester.pumpAndSettle();

    tester.view.physicalSize = const Size(600, 800);
    await tester.pumpAndSettle();
    expect(find.byType(GridView), findsNothing);
    tester.view.physicalSize = const Size(850, 800);
    await tester.pumpAndSettle();
    final grid = tester.widget<GridView>(find.byType(GridView));
    final delegate =
        grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
    expect(delegate.crossAxisCount, 2);
    expect(tester.takeException(), isNull);
  });
}
