import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_portfolio/app/configs/data.dart';
import 'package:my_portfolio/app/route/routes.dart';
import 'package:my_portfolio/my_portfolio.dart';
import 'package:my_portfolio/screens/home/home_screen.dart';
import 'package:my_portfolio/screens/home/projects_showcase.dart';
import 'package:my_portfolio/screens/project_details/project_details_screen.dart';
import 'package:my_portfolio/screens/projects/project_list_page.dart';
import 'package:visibility_detector/visibility_detector.dart';

void main() {
  setUp(
    () => VisibilityDetectorController.instance.updateInterval = Duration.zero,
  );

  Future<void> resize(WidgetTester tester, Size size) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    await tester.pumpAndSettle();
  }

  Future<void> cleanUp(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  }

  testWidgets('Home and menu survive repeated desktop/mobile resizing', (
    tester,
  ) async {
    await tester.pumpWidget(const MyPortfolio());
    expect(find.text('developer.stack'), findsOneWidget);
    expect(find.text('Flutter · Dart'), findsOneWidget);
    expect(find.text('Kotlin · Jetpack Compose'), findsOneWidget);
    expect(find.text('Java · Spring Boot'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/images/picture.jpeg',
      ),
      findsNothing,
    );
    for (final width in [1440.0, 1024.0, 768.0, 390.0, 320.0]) {
      await resize(tester, Size(width, 900));
      expect(tester.takeException(), isNull, reason: 'Home at $width');
      await tester.tap(find.byTooltip('Open navigation'));
      await tester.pumpAndSettle();
      expect(find.text('Education').hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull, reason: 'Menu at $width');
      await tester.tap(find.byTooltip('Close navigation'));
      await tester.pumpAndSettle();
    }
    await Scrollable.ensureVisible(
      tester.element(find.text('SEE MY WORK')),
      alignment: 0.5,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('SEE MY WORK'));
    await tester.pumpAndSettle();
    final position = tester.getTopLeft(find.byType(ProjectsShowcase)).dy;
    expect(position.abs(), lessThan(2));
    expect(tester.takeException(), isNull);
    await cleanUp(tester);
  });

  testWidgets('Animated menu routes and back navigation remain usable', (
    tester,
  ) async {
    await resize(tester, const Size(390, 900));
    await tester.pumpWidget(const MyPortfolio());
    await tester.pumpAndSettle();
    for (final entry in {
      'About': Routes.about,
      'Experience': Routes.experience,
      'Skills': Routes.skills,
      'Projects': Routes.projects,
      'Education': Routes.education,
      'Contact': Routes.contact,
    }.entries) {
      await tester.tap(find.byTooltip('Open navigation'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(entry.key).hitTestable());
      await tester.pumpAndSettle();
      final scaffold = tester.element(find.byType(Scaffold).last);
      expect(ModalRoute.of(scaffold)!.settings.name, entry.value);
      expect(tester.takeException(), isNull, reason: entry.key);
      tester.state<NavigatorState>(find.byType(Navigator).first).pop();
      await tester.pumpAndSettle();
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(tester.takeException(), isNull, reason: 'Back from ${entry.key}');
    }
    await cleanUp(tester);
  });

  testWidgets(
    'Content, gallery, and longest project title fit each breakpoint',
    (tester) async {
      await tester.pumpWidget(const MyPortfolio());
      await tester.pumpAndSettle();
      final navigator = tester.state<NavigatorState>(
        find.byType(Navigator).first,
      );
      for (final width in [320.0, 768.0, 1024.0, 1440.0]) {
        await resize(tester, Size(width, 900));
        for (final route in [
          Routes.about,
          Routes.experience,
          Routes.skills,
          Routes.projects,
          Routes.education,
          Routes.contact,
        ]) {
          navigator.pushNamed(route);
          await tester.pumpAndSettle();
          // Sweep the whole page, including lazily built sections and footer.
          final scrollable = find.byType(Scrollable).hitTestable().first;
          for (var step = 0; step < 10; step++) {
            await tester.drag(scrollable, const Offset(0, -600));
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull, reason: '$route at $width');
          }
          navigator.pop();
          await tester.pumpAndSettle();
        }
        navigator.pushNamed(Routes.projectDetails, arguments: Data.projects[7]);
        await tester.pumpAndSettle();
        expect(find.byType(ProjectDetailsScreen), findsOneWidget);
        expect(
          tester.takeException(),
          isNull,
          reason: 'Project detail at $width',
        );
        await tester.tap(find.byTooltip('About this project'));
        await tester.pumpAndSettle();
        expect(
          find.text('Polygon and geospatial functionality'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
        navigator.pop();
        await tester.pumpAndSettle();
      }
      await cleanUp(tester);
    },
  );

  testWidgets('Project gallery arrows scroll and open a project', (
    tester,
  ) async {
    await resize(tester, const Size(390, 900));
    await tester.pumpWidget(const MyPortfolio());
    await tester.pumpAndSettle();
    tester
        .state<NavigatorState>(find.byType(Navigator).first)
        .pushNamed(Routes.projects);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byType(ProjectListPage),
      400,
      scrollable: find.byType(Scrollable).hitTestable().first,
    );
    await tester.pumpAndSettle();
    await Scrollable.ensureVisible(
      tester.element(find.byTooltip('Next projects')),
      alignment: 0.5,
    );
    await tester.pumpAndSettle();
    for (var i = 0; i < 7; i++) {
      await tester.tap(find.byTooltip('Next projects'));
      await tester.pumpAndSettle();
    }
    final gallery = tester.widget<ListView>(
      find.descendant(
        of: find.byType(ProjectListPage),
        matching: find.byType(ListView),
      ),
    );
    expect(gallery.controller!.offset, greaterThan(0));
    await Scrollable.ensureVisible(
      tester.element(find.text('GIS-Based Land Registration System')),
      alignment: 0.5,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('GIS-Based Land Registration System'));
    await tester.pumpAndSettle();
    expect(find.byType(ProjectDetailsScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
    await cleanUp(tester);
  });

  testWidgets('Navigation fits a short landscape viewport', (tester) async {
    await resize(tester, const Size(844, 390));
    await tester.pumpWidget(const MyPortfolio());
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Open navigation'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Contact'));
    await tester.tap(find.text('Contact').hitTestable());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await cleanUp(tester);
  });
}
