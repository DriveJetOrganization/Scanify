import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:scanify/main.dart';

void main() {
  testWidgets('shows placeholder when no code has been scanned', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ScanResultCard(
            scannedValue: null,
            onCopy: _noop,
            onReset: _noop,
          ),
        ),
      ),
    );

    expect(find.text('Last result'), findsOneWidget);
    expect(
      find.text('Point the camera at a QR code to scan it.'),
      findsOneWidget,
    );
  });
}

void _noop() {}
