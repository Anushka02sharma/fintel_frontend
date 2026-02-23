import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fintelnew/core/widgets/primary_button.dart';
import 'package:fintelnew/features/gamification/widgets/xp_progress_bar.dart';

void main() {
  testWidgets('PrimaryButton renders label and handles tap', (WidgetTester tester) async {
    bool wasTapped = false;

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: PrimaryButton(
          label: 'Test Button',
          onPressed: () => wasTapped = true,
        ),
      ),
    ));

    final buttonFinder = find.byType(PrimaryButton);
    expect(buttonFinder, findsOneWidget);
    expect(find.text('Test Button'), findsOneWidget);

    await tester.tap(buttonFinder);
    await tester.pump();
    
    expect(wasTapped, true);
  });

  testWidgets('PrimaryButton shows CircularProgressIndicator when loading', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: PrimaryButton(
          label: 'Test Button',
          onPressed: () {},
          isLoading: true,
        ),
      ),
    ));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Test Button'), findsNothing);
  });

  testWidgets('XpProgressBar renders levels and text correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: XpProgressBar(
          currentXp: 50,
          nextLevelXp: 100,
          level: 2,
        ),
      ),
    ));

    expect(find.text('Level 2'), findsOneWidget);
    expect(find.text('50 / 100 XP'), findsOneWidget);
  });
}
