import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nammacampus/features/pdf_viewer/presentation/pdf_viewer_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('PdfViewerScreen Widget Tests', () {
    testWidgets('Displays error view when pdfUrl is empty',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: PdfViewerScreen(
            pdfUrl: '',
            title: 'Empty Document',
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Unable to Load PDF'), findsOneWidget);
      expect(find.text('No valid document URL provided.'), findsOneWidget);
      expect(find.text('Retry Download'), findsOneWidget);
    });

    testWidgets('Renders AppBar with title, back button and popup menu',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: PdfViewerScreen(
            pdfUrl: 'https://example.com/test.pdf',
            title: 'Engineering Mathematics',
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Engineering Mathematics'), findsOneWidget);
      expect(find.byType(PopupMenuButton<String>), findsOneWidget);

      // Open Popup Menu
      await tester.tap(find.byType(PopupMenuButton<String>));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('Share Resource'), findsOneWidget);
      expect(find.text('Report Issue'), findsOneWidget);
      expect(find.text('Reload Document'), findsOneWidget);
    });

    testWidgets('Tapping on PDF toggles immersive mode',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: PdfViewerScreen(
            pdfUrl: 'https://example.com/test.pdf',
            title: 'Engineering Mathematics',
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      // Initial state: AppBar is visible (Offset.zero)
      final initialSlideFinder = find.byType(AnimatedSlide).first;
      expect(initialSlideFinder, findsOneWidget);
      AnimatedSlide slideWidget = tester.widget(initialSlideFinder);
      expect(slideWidget.offset, equals(Offset.zero));

      // Tap on body / center of screen to toggle immersive mode
      await tester.tapAt(const Offset(200, 300));
      await tester.pump(const Duration(milliseconds: 100));

      slideWidget = tester.widget(initialSlideFinder);
      expect(slideWidget.offset, equals(const Offset(0, -1)));

      // Tap again to exit immersive mode
      await tester.tapAt(const Offset(200, 300));
      await tester.pump(const Duration(milliseconds: 100));

      slideWidget = tester.widget(initialSlideFinder);
      expect(slideWidget.offset, equals(Offset.zero));
    });
  });
}
