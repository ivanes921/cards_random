// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../lib/main.dart';

void main() {
  testWidgets('Имитируем нажатие кнопки и меняем состояние вручную', (WidgetTester tester) async {
    await tester.pumpWidget(CardsRandomApp());
    await tester.pumpAndSettle();

    // Проверяем, что кнопка изначально "Начать"
    expect(find.widgetWithText(ElevatedButton, 'Начать'), findsOneWidget);

    // Находим сам StatefulWidget CardsRandomizer
    final stateFinder = find.byType(CardsRandomizer);

    // Получаем состояние виджета через динамическое приведение к dynamic
    final dynamic state = tester.state(stateFinder);

    // Имитируем нажатие кнопки: вручную меняем isShuffling
    state.setState(() {
      state.isShuffling = true;
      state.isCardVisible = true;
      state.currentCard = state.secretCards[0]; // можно любое
    });

    // Обновляем UI
    await tester.pump();

    // Теперь кнопка должна быть "Стоп"
    expect(find.widgetWithText(ElevatedButton, 'Стоп'), findsOneWidget);

    // Дополнительно проверяем, что карта отображается
    expect(find.byType(Image), findsOneWidget);
  });
}