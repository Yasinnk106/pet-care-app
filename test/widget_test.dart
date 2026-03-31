import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pet_app/main.dart';

void main() {
  testWidgets('shows sign in and enters dashboard on a compact phone', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const PetCareApp());
    await tester.pumpAndSettle();

    expect(find.text('Sign in to PetCare+'), findsOneWidget);
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Care for Luna'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows every requested feature in Explore', (tester) async {
    await tester.pumpWidget(const PetCareApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    const featureTitles = [
      'Vet appointment booking',
      'Pet grooming services',
      'Pet food delivery',
      'Pet walking booking',
      'Pet boarding options',
      'Vaccination reminders',
      'Pet insurance',
      'Lost pet finder',
      'Pet training services',
      'Pet product marketplace',
      'AI-powered health monitoring',
      'Pet behavior analytics',
      'Smart feeding schedules',
      'Tele-veterinary services',
      'Pet social network',
      'Breed-specific recommendations',
      'Pet wellness tracking',
      'Automated pet supplies',
      'Pet hotel management',
      'Pet care subscription boxes',
    ];

    for (final title in featureTitles) {
      await tester.scrollUntilVisible(
        find.text(title),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(find.text(title), findsOneWidget);
    }
  });

  testWidgets('shows log out option in Profile', (tester) async {
    await tester.pumpWidget(const PetCareApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Account actions'), findsOneWidget);
    expect(find.text('Log out'), findsOneWidget);
  });
}
