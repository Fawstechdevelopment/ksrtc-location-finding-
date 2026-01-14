// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ksrtc_location_finding/main.dart';

void main() {
  testWidgets('App smoke test renders home and navigation', (WidgetTester tester) async {
    await tester.pumpWidget(const KSRTCLiveTrackApp());

    // Verify Home screen app bar title renders
    expect(find.text('KSRTC LiveTrack'), findsOneWidget);

    // Verify bottom navigation is present with expected labels
    expect(find.byType(BottomNavigationBar), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Routes'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Alerts'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
