import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pr5/main.dart';

void main() {
  testWidgets('Вход проверяет поля, переводит фокус и открывает профиль', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    final fields = find.byType(TextFormField);

    await tester.tap(find.text('Войти'));
    await tester.pumpAndSettle();
    expect(find.text('Заполните поле'), findsNWidgets(2));

    await tester.enterText(fields.at(0), 'ivan@example.ru');
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<EditableText>(find.byType(EditableText).at(1))
          .focusNode
          .hasFocus,
      isTrue,
    );

    await tester.enterText(fields.at(1), 'abc123');
    await tester.tap(find.text('Войти'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Нужно от 6 символов'), findsOneWidget);

    await tester.tap(find.byTooltip('Показать пароль'));
    await tester.pump();
    expect(
      tester.widget<EditableText>(find.byType(EditableText).at(1)).obscureText,
      isFalse,
    );

    await tester.enterText(fields.at(1), 'abc12+');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.text('Профиль'), findsOneWidget);
    expect(find.text('ivan@example.ru'), findsOneWidget);
  });

  testWidgets('Регистрация проверяет совпадение и передаёт данные профилю', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Нет аккаунта? Зарегистрируйтесь'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Семён Иванов');
    await tester.enterText(fields.at(1), 'ivan@example.ru');
    await tester.enterText(fields.at(2), 'Абв12-');
    await tester.enterText(fields.at(3), 'Абв13-');
    await tester.tap(find.text('Зарегистрироваться'));
    await tester.pumpAndSettle();
    expect(find.text('Пароли не совпадают'), findsOneWidget);

    await tester.enterText(fields.at(3), 'Абв12-');
    await tester.tap(find.text('Зарегистрироваться'));
    await tester.pumpAndSettle();
    expect(find.text('Профиль'), findsOneWidget);
    expect(find.text('Семён Иванов'), findsOneWidget);
    expect(find.text('ivan@example.ru'), findsOneWidget);

    await tester.enterText(fields.at(2), 'abc12_');
    await tester.enterText(fields.at(3), 'abc12_');
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(find.text('Профиль обновлён'), findsOneWidget);

    await tester.tap(find.text('К алгоритмам сортировки'));
    await tester.pumpAndSettle();
    expect(find.text('Sorting algorithms'), findsOneWidget);
  });
}
