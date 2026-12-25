import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr_flutter_ce/qr_flutter.dart';

void main() {
  testWidgets('shows errorStateBuilder when data is too long', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: QrImageView(
            data: 'test' * 999,
            size: 200,
            errorStateBuilder: (context, error) => const Text('too long'),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('too long'), findsOneWidget);
  });

  testWidgets('shows errorStateBuilder when data is too long for version', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: QrImageView(
            data: 'test' * 20,
            version: 1,
            size: 200,
            errorStateBuilder: (context, error) => const Text('too long'),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('too long'), findsOneWidget);
  });
}
