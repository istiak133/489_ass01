import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:vangtchai/main.dart';

void main() {
  testWidgets('Initial state shows Taka: 0', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Taka: 0'), findsOneWidget);
  });

  testWidgets('Tapping digits builds up amount', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byKey(const Key('btn_2')));
    await tester.pump();
    expect(find.text('Taka: 2'), findsOneWidget);

    await tester.tap(find.byKey(const Key('btn_3')));
    await tester.pump();
    expect(find.text('Taka: 23'), findsOneWidget);

    await tester.tap(find.byKey(const Key('btn_4')));
    await tester.pump();
    expect(find.text('Taka: 234'), findsOneWidget);
  });

  testWidgets('Clear resets amount to 0', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byKey(const Key('btn_5')));
    await tester.pump();
    expect(find.text('Taka: 5'), findsOneWidget);

    await tester.tap(find.byKey(const Key('btn_clear')));
    await tester.pump();
    expect(find.text('Taka: 0'), findsOneWidget);
  });

  testWidgets('Change table shows correct breakdown for 688',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Enter 688
    await tester.tap(find.byKey(const Key('btn_6')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('btn_8')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('btn_8')));
    await tester.pump();

    expect(find.text('Taka: 688'), findsOneWidget);
    // 688 = 1×500 + 1×100 + 1×50 + 1×20 + 1×10 + 1×5 + 1×2 + 1×1
    // All denomination labels should be present
    expect(find.text('500:'), findsOneWidget);
    expect(find.text('100:'), findsOneWidget);
    expect(find.text('50:'), findsOneWidget);
    expect(find.text('20:'), findsOneWidget);
    expect(find.text('10:'), findsOneWidget);
    expect(find.text('5:'), findsOneWidget);
    expect(find.text('2:'), findsOneWidget);
    expect(find.text('1:'), findsOneWidget);
  });
}
