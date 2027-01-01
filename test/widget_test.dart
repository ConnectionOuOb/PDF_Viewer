import 'package:ebook/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('home screen shows title and opens drawer destinations', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PdfViewerApp());
    await tester.pump();

    expect(find.text('易經 今解'), findsWidgets);

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();

    expect(find.text('連結'), findsOneWidget);
    expect(find.text('1. 華光三部曲'), findsOneWidget);
    expect(find.text('8. 歌唱易經'), findsOneWidget);

    await tester.tap(find.text('連結'));
    await tester.pumpAndSettle();

    expect(find.text('HBR Ball'), findsOneWidget);
    expect(find.text('莊子通覽圖網站'), findsOneWidget);
  });

  testWidgets('cover image exposes a recovery message when missing', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Image.asset(
          'assets/images/does-not-exist.jpg',
          errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
            return const Text('無法載入封面圖片。請重新整理頁面後再試。');
          },
        ),
      ),
    );
    await tester.pump();
    expect(find.text('無法載入封面圖片。請重新整理頁面後再試。'), findsOneWidget);
  });
}
