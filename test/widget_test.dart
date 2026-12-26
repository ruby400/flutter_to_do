import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_to_do/main.dart';

Future<void> addTodo(WidgetTester tester, String text) async {
  await tester.tap(find.byIcon(Icons.add));
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextField), text);
  await tester.tap(find.text('저장'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('할 일을 추가하고 체크하고 지운다', (tester) async {
    await tester.pumpWidget(const MyApp());

    await addTodo(tester, '우유 사기');
    expect(find.text('우유 사기'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);

    await tester.tap(find.text('삭제'));
    await tester.pump();
    expect(find.text('우유 사기'), findsNothing);
  });

  testWidgets('긴 할 일도 화면 밖으로 넘치지 않는다', (tester) async {
    await tester.pumpWidget(const MyApp());

    await addTodo(tester, '아주 긴 할 일 ' * 20);

    expect(tester.takeException(), isNull);
    expect(find.text('삭제').hitTestable(), findsOneWidget);
  });
}
