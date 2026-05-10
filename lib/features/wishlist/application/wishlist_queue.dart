library;

import 'package:equatable/equatable.dart';
import 'package:state_queue/state_queue.dart';

import 'package:about_me/core/models.dart';
import 'package:about_me/core/repositories/catalog_repositories.dart';

final class WishlistState extends Equatable {
  const WishlistState({
    this.favoriteIds = const {},
    this.products = const [],
    this.pendingIds = const {},
    this.lastError,
  });

  final Set<String> favoriteIds;
  final List<Product> products;
  final Set<String> pendingIds;
  final String? lastError;

  bool isFavorite(String id) => favoriteIds.contains(id);

  WishlistState copyWith({
    Set<String>? favoriteIds,
    List<Product>? products,
    Set<String>? pendingIds,
    String? lastError,
    bool clearError = false,
  }) {
    return WishlistState(
      favoriteIds: favoriteIds ?? this.favoriteIds,
      products: products ?? this.products,
      pendingIds: pendingIds ?? this.pendingIds,
      lastError: clearError ? null : lastError ?? this.lastError,
    );
  }

  @override
  List<Object?> get props => [favoriteIds, products, pendingIds, lastError];
}

final class WishlistQueue extends StateQueue<WishlistState> {
  WishlistQueue({
    required ProductRepository productRepository,
    required WishlistRepository wishlistRepository,
  }) : _productRepository = productRepository,
       _wishlistRepository = wishlistRepository,
       super(const WishlistState()) {
    load();
  }

  final ProductRepository _productRepository;
  final WishlistRepository _wishlistRepository;

  void load() {
    run((state) async* {
      final idsResult = await _wishlistRepository.getFavoriteIds();
      final productsResult = await _productRepository.getProducts();
      final favoriteIds = idsResult.when(
        success: (ids) => ids,
        failure: (_) => <String>{},
      );
      final allProducts = productsResult.when(
        success: (products) => products,
        failure: (_) => <Product>[],
      );
      yield state.copyWith(
        favoriteIds: favoriteIds,
        products: _favoriteProducts(allProducts, favoriteIds),
        clearError: true,
      );
    });
  }

  void toggle(String productId) {
    run((state) async* {
      final previousIds = state.favoriteIds;
      final nextIds = {...previousIds};
      nextIds.contains(productId)
          ? nextIds.remove(productId)
          : nextIds.add(productId);

      final allProductsResult = await _productRepository.getProducts();
      final allProducts = allProductsResult.when(
        success: (products) => products,
        failure: (_) => <Product>[],
      );

      final optimisticState = state.copyWith(
        favoriteIds: nextIds,
        products: _favoriteProducts(allProducts, nextIds),
        pendingIds: {...state.pendingIds, productId},
        clearError: true,
      );
      yield optimisticState;

      final saveResult = await _wishlistRepository.saveFavoriteIds(nextIds);
      yield saveResult.when(
        success:
            (_) => optimisticState.copyWith(
              pendingIds: {...optimisticState.pendingIds}..remove(productId),
              clearError: true,
            ),
        failure:
            (failure) => state.copyWith(
              favoriteIds: previousIds,
              products: _favoriteProducts(allProducts, previousIds),
              pendingIds: {...state.pendingIds}..remove(productId),
              lastError: failure.message,
            ),
      );
    });
  }

  static List<Product> _favoriteProducts(
    List<Product> products,
    Set<String> favoriteIds,
  ) {
    return products
        .where((product) => favoriteIds.contains(product.id))
        .map((product) => product.copyWith(isFavorite: true))
        .toList(growable: false);
  }
}
