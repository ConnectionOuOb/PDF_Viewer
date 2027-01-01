import 'package:ebook/define.dart';
import 'package:ebook/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('declared page counts stay within 1-based textbook bounds', () {
    for (final book in books) {
      expect(book.pageCount, greaterThan(0));
      expect(book.currentPage, 1);
    }
    expect(books.length, 18);
    expect(books[4].pageCount, 126);
    expect(books[7].pageCount, 7);
  });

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
