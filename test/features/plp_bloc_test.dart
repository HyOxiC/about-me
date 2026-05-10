import 'package:about_me/core/repositories/catalog_repositories.dart';
import 'package:about_me/features/plp/application/plp_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PlpBloc', () {
    blocTest<PlpBloc, PlpState>(
      'loads products and categories',
      build: () => PlpBloc(productRepository: const FixtureProductRepository()),
      act: (bloc) => bloc.add(const PlpRequested()),
      verify: (bloc) {
        expect(bloc.state.visibleProducts, isNotEmpty);
        expect(bloc.state.categories, contains('Dresses'));
      },
    );

    blocTest<PlpBloc, PlpState>(
      'filters by category and sorts by discount',
      build: () => PlpBloc(productRepository: const FixtureProductRepository()),
      act: (bloc) async {
        bloc.add(const PlpRequested());
        await Future<void>.delayed(Duration.zero);
        bloc
          ..add(const PlpCategoryChanged('Dresses'))
          ..add(const PlpSortChanged('Discount'));
      },
      verify: (bloc) {
        expect(
          bloc.state.visibleProducts.every(
            (product) => product.category == 'Dresses',
          ),
          isTrue,
        );
      },
    );

    blocTest<PlpBloc, PlpState>(
      'returns empty results for unmatched query',
      build: () => PlpBloc(productRepository: const FixtureProductRepository()),
      act: (bloc) async {
        bloc.add(const PlpRequested());
        await Future<void>.delayed(Duration.zero);
        bloc.add(const PlpQueryChanged('zzzz-not-a-product'));
      },
      wait: const Duration(milliseconds: 300),
      verify: (bloc) => expect(bloc.state.visibleProducts, isEmpty),
    );
  });
}
