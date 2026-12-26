import 'package:devfolio/const/projects_const.dart';
import 'package:devfolio/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App launches on the home page with all nav tabs', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Projects'), findsOneWidget);
    expect(find.text('Resume'), findsOneWidget);
    expect(find.text('Contact'), findsOneWidget);
  });

  testWidgets('Projects page shows every project on a small phone', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Projects'));
    await tester.pumpAndSettle();

    final list = find.descendant(
      of: find.byType(ListView),
      matching: find.byType(Scrollable),
    );
    for (final project in projectList) {
      await tester.scrollUntilVisible(find.text(project.title), 100, scrollable: list);
      expect(find.text(project.title), findsOneWidget);
    }
  });

  testWidgets('Resume page shows all its text', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Resume'));
    await tester.pumpAndSettle();

    // Text that doesn't fit in its card makes this test fail.
    expect(find.text('Intern Flutter Developer'), findsNWidgets(2));
    expect(find.text("Bachelor's Degree in Computer Engineering"), findsOneWidget);
  });

  testWidgets('Contact form marks every empty field when SEND is pressed', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Contact'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('SEND'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('SEND'));
    await tester.pumpAndSettle();

    expect(find.text('Name cannot be empty'), findsOneWidget);
    expect(find.text('Please enter a valid email address'), findsOneWidget);
    expect(find.text('Message cannot be empty'), findsOneWidget);
  });
}
