import 'package:ebook/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('preview home opens drawer destinations', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PdfViewerApp());
    await tester.pump();

    expect(find.text('知識通覽法（Hippocampus maps）'), findsOneWidget);

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();

    expect(find.text('連結'), findsOneWidget);
    expect(find.text('1. 華光三部曲'), findsOneWidget);

    await tester.tap(find.text('連結'));
    await tester.pumpAndSettle();

    expect(find.text('HBR Ball'), findsOneWidget);
    expect(find.text('莊子通覽圖網站'), findsOneWidget);
  });
}
