// Smoke test: the portfolio page mounts without throwing.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_portfolio/main.dart';

void main() {
  testWidgets('PortfolioPage mounts', (WidgetTester tester) async {
    await tester.pumpWidget(const MyPortfolioApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
