import 'package:about_me/core/repositories/catalog_repositories.dart';
import 'package:about_me/features/style_quiz/application/style_quiz_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('StyleQuizBloc', () {
    blocTest<StyleQuizBloc, StyleQuizState>(
      'loads options from repositories',
      build:
          () => StyleQuizBloc(
            productRepository: const FixtureProductRepository(),
          ),
      act: (bloc) => bloc.add(const StyleQuizOptionsRequested()),
      wait: Duration.zero,
      verify: (bloc) {
        expect(bloc.state.styleOptions, isNotEmpty);
        expect(bloc.state.brandOptions, isNotEmpty);
      },
    );

    blocTest<StyleQuizBloc, StyleQuizState>(
      'requires at least one style and one brand before completion',
      build:
          () => StyleQuizBloc(
            productRepository: const FixtureProductRepository(),
          ),
      act: (bloc) {
        bloc
          ..add(const StyleQuizNextPressed())
          ..add(const StyleQuizNextPressed())
          ..add(const StyleQuizStyleToggled('Minimal'))
          ..add(const StyleQuizNextPressed())
          ..add(const StyleQuizBrandToggled('EDITED'))
          ..add(const StyleQuizNextPressed())
          ..add(const StyleQuizSizeChanged('L'))
          ..add(const StyleQuizNextPressed());
      },
      verify: (bloc) {
        expect(bloc.state.completedPreferences, isNotNull);
        expect(bloc.state.completedPreferences!.preferredSize, 'L');
      },
    );
  });
}
