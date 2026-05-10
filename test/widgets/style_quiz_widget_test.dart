import 'package:about_me/core/models.dart';
import 'package:about_me/core/repositories/catalog_repositories.dart';
import 'package:about_me/core/theme/app_theme.dart';
import 'package:about_me/core/widgets/commerce_widgets.dart';
import 'package:about_me/features/style_quiz/presentation/style_quiz_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('style quiz completes on a compact screen', (tester) async {
    _setCompactPhone(tester);
    final completed = <QuizPreferences>[];

    await tester.pumpWidget(
      _QuizHost(onComplete: (prefs) => completed.add(prefs)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Let us get personal.'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('What should the feed feel like?'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('What should the feed feel like?'), findsOneWidget);

    await tester.tap(find.text('Minimal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Brands with signal.'), findsOneWidget);

    await tester.tap(find.text('EDITED'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Perfect fit.'), findsOneWidget);

    await tester.tap(find.text('L'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start Shopping'));
    await tester.pumpAndSettle();

    expect(completed, hasLength(1));
    expect(completed.single.styleTags, contains('Minimal'));
    expect(completed.single.brands, contains('EDITED'));
    expect(completed.single.preferredSize, 'L');
    expect(tester.takeException(), isNull);
  });

  testWidgets('bottom navigation keeps labels and badge inside the bar', (
    tester,
  ) async {
    _setCompactPhone(tester, width: 320);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: const SizedBox.expand(),
          bottomNavigationBar: GlassNavBar(
            currentIndex: 2,
            favoriteCount: 12,
            onTap: (_) {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('For you'), findsOneWidget);
    expect(find.text('Wishlist'), findsOneWidget);
    expect(find.text('12'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

class _QuizHost extends StatelessWidget {
  const _QuizHost({required this.onComplete});

  final ValueChanged<QuizPreferences> onComplete;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<ProductRepository>(
      create: (_) => const FixtureProductRepository(),
      child: MaterialApp(
        theme: AppTheme.light,
        home: StyleQuizScreen(onComplete: onComplete),
      ),
    );
  }
}

void _setCompactPhone(
  WidgetTester tester, {
  double width = 390,
  double height = 844,
}) {
  final view = tester.view;
  view.physicalSize = Size(width, height);
  view.devicePixelRatio = 1;
  addTearDown(() {
    view.resetPhysicalSize();
    view.resetDevicePixelRatio();
  });
}
