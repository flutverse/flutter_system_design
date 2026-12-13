import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutterui/main.dart';

void main() {
  testWidgets('showcase app builds with theme and responsive components', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MyApp());
    await tester.pump();
  
    expect(find.text('Android Layout'), findsOneWidget);
    expect(find.text('Open Notifications'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
