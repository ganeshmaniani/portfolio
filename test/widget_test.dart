import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sudalai_portfolio/core/utils/validators.dart';
import 'package:sudalai_portfolio/core/widgets/custom_cursor_overlay.dart';
import 'package:sudalai_portfolio/data/models/project_model.dart';
import 'package:sudalai_portfolio/data/portfolio_data.dart';
import 'package:sudalai_portfolio/features/contact/contact_form.dart';
import 'package:sudalai_portfolio/features/contact/contact_service.dart';
import 'package:sudalai_portfolio/features/not_found/not_found_screen.dart';
import 'package:sudalai_portfolio/main.dart';
import 'package:visibility_detector/visibility_detector.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  group('PortfolioData & Validators unit tests', () {
    test('contains all 17 projects across Wenoxo (12) and Vingreen (5)', () {
      expect(PortfolioData.projects.length, 17);
      expect(
        PortfolioData.projects
            .where((p) => p.matchesFilter(ProjectFilter.wenoxo))
            .length,
        12,
      );
      expect(
        PortfolioData.projects
            .where((p) => p.matchesFilter(ProjectFilter.vingreen))
            .length,
        5,
      );
    });

    test('validates contact form fields properly', () {
      expect(Validators.requiredName(''), isNotNull);
      expect(Validators.requiredName('A'), isNotNull);
      expect(Validators.requiredName('Sudalai'), isNull);

      expect(Validators.email('invalid-email'), isNotNull);
      expect(Validators.email('sudalaiganesh05@gmail.com'), isNull);

      expect(Validators.message('short'), isNotNull);
      expect(
        Validators.message('Interested in collaborating on a Flutter app.'),
        isNull,
      );
    });
  });

  group('Responsive layout & interaction tests (320px to 2560px)', () {
    final viewports = <String, Size>{
      'Mobile 320px': const Size(320, 640),
      'Mobile 375px': const Size(375, 812),
      'Mobile Landscape 640x360': const Size(640, 360),
      'Tablet 768px': const Size(768, 1024),
      'Desktop 1280px': const Size(1280, 800),
      'Large Desktop 1440px': const Size(1440, 900),
      'Ultra-Wide 2560px': const Size(2560, 1440),
    };

    for (final entry in viewports.entries) {
      testWidgets('renders without overflow at ${entry.key}', (tester) async {
        tester.view.physicalSize = entry.value;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(const ProviderScope(child: PortfolioApp()));
        await tester.pump(const Duration(milliseconds: 300));

        expect(find.text('Sudalai Ganesh M'), findsWidgets);
      });
    }

    testWidgets('toggles light and dark theme', (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(const ProviderScope(child: PortfolioApp()));
      await tester.pump(const Duration(milliseconds: 200));

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.themeMode, ThemeMode.dark);

      await tester.tap(find.byTooltip('Switch to Light Mode'));
      await tester.pump(const Duration(milliseconds: 200));

      final updatedApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(updatedApp.themeMode, ThemeMode.light);
    });

    testWidgets('filters projects and opens project detail dialog', (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(const ProviderScope(child: PortfolioApp()));
      await tester.pump(const Duration(milliseconds: 200));

      final vingreenChip = find.text('Vingreen');
      await Scrollable.ensureVisible(
        tester.element(vingreenChip),
        alignment: 0.35,
      );
      await tester.pump(const Duration(milliseconds: 200));
      await tester.tap(vingreenChip);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump();

      expect(find.text('TheMovers Customer'), findsOneWidget);
      expect(find.text('Figgy'), findsNothing);

      final projectCardTitle = find.text('TheMovers Customer');
      await Scrollable.ensureVisible(
        tester.element(projectCardTitle),
        alignment: 0.4,
      );
      await tester.pump(const Duration(milliseconds: 150));
      await tester.tap(projectCardTitle);
      await tester.pump(const Duration(milliseconds: 250));

      expect(find.text('Key Highlights'), findsOneWidget);
      expect(find.text('Technology Stack'), findsOneWidget);
    });

    testWidgets('renders 404 NotFoundScreen cleanly', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: NotFoundScreen()),
      );
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('404'), findsOneWidget);
      expect(find.text('Return to Portfolio'), findsOneWidget);
    });

    testWidgets('submits ContactForm directly via ContactService', (tester) async {
      final fakeService = _FakeContactService();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: ContactForm(service: fakeService),
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextFormField).at(0), 'Arjun Kumar');
      await tester.enterText(
        find.byType(TextFormField).at(1),
        'arjun@example.com',
      );
      await tester.enterText(
        find.byType(TextFormField).at(4),
        'Looking to hire a Flutter developer for our fintech app.',
      );

      await tester.tap(find.text('Send'));
      await tester.pump(const Duration(milliseconds: 200));

      expect(fakeService.lastSubmission?.name, 'Arjun Kumar');
      expect(find.text('Direct message delivered!'), findsWidgets);
    });

    testWidgets('CustomCursorOverlay tracks mouse hover without blocking taps',
        (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: CustomCursorOverlay(
            child: Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () => tapped = true,
                  child: const Text('Click Me'),
                ),
              ),
            ),
          ),
        ),
      );

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);
      await gesture.moveTo(const Offset(120, 140));
      await tester.pump(const Duration(milliseconds: 100));

      await tester.tap(find.text('Click Me'));
      await tester.pump();
      expect(tapped, isTrue);
    });

    test('FormSubmitContactService parses FormSubmit success string response',
        () async {
      final mockClient = MockClient((request) async {
        return http.Response(
          '{"success":"true","message":"The form was submitted successfully."}',
          200,
          headers: {'content-type': 'application/json'},
        );
      });

      final service = FormSubmitContactService(client: mockClient);
      final result = await service.send(
        const ContactSubmission(
          name: 'Ganesh',
          email: 'sudalaiganesh99@gmail.com',
          message: 'Hello portfolio test',
        ),
      );

      expect(result.success, isTrue);
    });

    testWidgets('scrolls smoothly from Hero down to Footer without stalling',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(const ProviderScope(child: PortfolioApp()));
      await tester.pump(const Duration(milliseconds: 200));

      final scrollable = find.byType(SingleChildScrollView).first;
      for (var i = 0; i < 12; i++) {
        await tester.drag(scrollable, const Offset(0, -600));
        await tester.pump(const Duration(milliseconds: 100));
      }

      expect(find.text('Contact me'), findsWidgets);
    });
  });
}

class _FakeContactService implements ContactService {
  ContactSubmission? lastSubmission;

  @override
  Future<ContactSendResult> send(
    ContactSubmission submission, {
    BuildContext? context,
  }) async {
    lastSubmission = submission;
    return const ContactSendResult(
      success: true,
      feedback: 'Direct message delivered!',
    );
  }
}
