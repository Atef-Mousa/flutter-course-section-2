import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:play_dice_4/main.dart';

void main() {
  testWidgets('dice start at 1 and 1 with a total of 2', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('total is 2'), findsOneWidget);
    expect(find.text('1'), findsNWidgets(2));
  });

  testWidgets('roll gives a total between 2 and 12, reset goes back to 1 and 1',
      (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.widgetWithText(ElevatedButton, 'roll'));
    await tester.pump();

    final totalText = tester.widget<Text>(find.textContaining('total is')).data!;
    final total = int.parse(totalText.replaceFirst('total is ', ''));
    expect(total, inInclusiveRange(2, 12));

    await tester.tap(find.widgetWithText(ElevatedButton, 'reset'));
    await tester.pump();

    expect(find.text('total is 2'), findsOneWidget);
    expect(find.text('1'), findsNWidgets(2));
  });
}
