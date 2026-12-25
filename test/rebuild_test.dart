import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr_flutter_ce/qr_flutter.dart';

void main() {
  testWidgets('embedded image stays visible when the parent rebuilds',
      (tester) async {
    final image = FileImage(File('test/.images/logo_yakka.png'));
    late StateSetter rebuild;
    var counter = 0;

    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.runAsync(
      () => precacheImage(image, tester.element(find.byType(SizedBox))),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: StatefulBuilder(
            builder: (context, setState) {
              rebuild = setState;
              return Column(
                children: [
                  Text('$counter'),
                  QrImageView(
                    data: 'same data',
                    size: 200,
                    embeddedImage: image,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
    await tester.pump();

    QrPainter painter() => tester
        .widget<CustomPaint>(
          find.descendant(
            of: find.byType(QrImageView),
            matching: find.byType(CustomPaint),
          ),
        )
        .painter! as QrPainter;

    expect(painter().embeddedImage, isNotNull);

    rebuild(() => counter++);
    await tester.pump();

    expect(painter().embeddedImage, isNotNull);
  });

  test('changing the gradient repaints', () {
    QrPainter make(Gradient? g) => QrPainter(
          data: 'gradient',
          version: QrVersions.auto,
          gradient: g,
        );
    const a = LinearGradient(colors: [Colors.red, Colors.blue]);
    const b = LinearGradient(colors: [Colors.green, Colors.blue]);
    expect(make(a).shouldRepaint(make(b)), isTrue);
  });
}
