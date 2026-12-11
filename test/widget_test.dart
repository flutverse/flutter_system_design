import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_system_design/main.dart';

void main() {
  testWidgets('showcase app builds with theme and responsive components', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const BootDemoApp());
    await tester.pump();
  
    expect(find.text('BootDemoApp'), findsOneWidget);
    expect(find.text('Bootstrap + Material 3 System'), findsOneWidget);
    expect(find.text('Responsive 12-Column Grid'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
