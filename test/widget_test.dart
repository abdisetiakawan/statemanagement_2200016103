// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:statemanagement_2200016103/main.dart';

void main() {
  testWidgets('Home page lists every state management demo',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: StateManagementApp()));

    expect(find.text('State Management Demos'), findsOneWidget);
    expect(find.text('Provider'), findsOneWidget);
    expect(find.text('Riverpod'), findsOneWidget);
    expect(find.text('Bloc'), findsOneWidget);
    expect(find.text('GetX'), findsOneWidget);
    expect(find.text('MobX'), findsOneWidget);
    expect(find.text('Redux'), findsOneWidget);
  });
}
