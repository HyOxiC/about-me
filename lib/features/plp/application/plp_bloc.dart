library;

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:about_me/core/constants/motion.dart';
import 'package:about_me/core/models.dart';
import 'package:about_me/core/repositories/catalog_repositories.dart';

sealed class PlpEvent extends Equatable {
  const PlpEvent();

  @override
  List<Object?> get props => [];
}

final class PlpRequested extends PlpEvent {
  const PlpRequested();
}

final class PlpCategoryChanged extends PlpEvent {
  const PlpCategoryChanged(this.category);

  final String category;

  @override
  List<Object?> get props => [category];
}

final class PlpQueryChanged extends PlpEvent {
  const PlpQueryChanged(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}

final class PlpSortChanged extends PlpEvent {
  const PlpSortChanged(this.sortBy);

  final String sortBy;

  @override
  List<Object?> get props => [sortBy];
}

final class PlpState extends Equatable {
  const PlpState({
    this.allProducts = const [],
    this.visibleProducts = const [],
    this.categories = const ['All'],
    this.selectedCategory = 'All',
    this.query = '',
    this.sortBy = 'Relevance',
    this.isLoading = false,
    this.lastError,
  });

  final List<Product> allProducts;
  final List<Product> visibleProducts;
  final List<String> categories;
  final String selectedCategory;
  final String query;
  final String sortBy;
  final bool isLoading;
  final String? lastError;

  PlpState copyWith({
    List<Product>? allProducts,
    List<Product>? visibleProducts,
    List<String>? categories,
    String? selectedCategory,
    String? query,
    String? sortBy,
    bool? isLoading,
    String? lastError,
    bool clearError = false,
  }) {
    return PlpState(
      allProducts: allProducts ?? this.allProducts,
      visibleProducts: visibleProducts ?? this.visibleProducts,
      categories: categories ?? this.categories,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      query: query ?? this.query,
      sortBy: sortBy ?? this.sortBy,
      isLoading: isLoading ?? this.isLoading,
      lastError: clearError ? null : lastError ?? this.lastError,
    );
  }

  @override
  List<Object?> get props => [
    allProducts,
    visibleProducts,
    categories,
    selectedCategory,
    query,
    sortBy,
    isLoading,
    lastError,
  ];
}

final class PlpBloc extends Bloc<PlpEvent, PlpState> {
  PlpBloc({required ProductRepository productRepository})
    : _productRepository = productRepository,
      super(const PlpState()) {
    on<PlpRequested>(_onRequested);
    on<PlpCategoryChanged>(_onCategoryChanged);
    on<PlpQueryChanged>(_onQueryChanged, transformer: restartable());
    on<PlpSortChanged>(_onSortChanged);
  }

  final ProductRepository _productRepository;

  Future<void> _onCategoryChanged(
    PlpCategoryChanged event,
    Emitter<PlpState> emit,
  ) async {
    emit(
      _filtered(
        state.copyWith(selectedCategory: event.category, clearError: true),
      ),
    );
  }

  Future<void> _onQueryChanged(
    PlpQueryChanged event,
    Emitter<PlpState> emit,
  ) async {
    await Future<void>.delayed(Motion.searchDebounce);
    emit(_filtered(state.copyWith(query: event.query, clearError: true)));
  }

  Future<void> _onRequested(PlpRequested event, Emitter<PlpState> emit) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    final productsResult = await _productRepository.getProducts();
    final categoriesResult = await _productRepository.getCategories();
    productsResult.when(
      success: (products) {
        final categories = categoriesResult.when(
          success: (value) => value,
          failure: (_) => const ['All'],
        );
        emit(
          _filtered(
            state.copyWith(
              allProducts: products,
              categories: categories,
              isLoading: false,
              clearError: true,
            ),
          ),
        );
      },
      failure:
          (failure) => emit(
            state.copyWith(isLoading: false, lastError: failure.message),
          ),
    );
  }

  Future<void> _onSortChanged(
    PlpSortChanged event,
    Emitter<PlpState> emit,
  ) async {
    emit(_filtered(state.copyWith(sortBy: event.sortBy, clearError: true)));
  }

  PlpState _filtered(PlpState source) {
    var products = [...source.allProducts];
    if (source.selectedCategory != 'All') {
      products =
          products
              .where((product) => product.category == source.selectedCategory)
              .toList();
    }
    final query = source.query.trim().toLowerCase();
    if (query.isNotEmpty) {
      products =
          products
              .where(
                (product) =>
                    product.name.toLowerCase().contains(query) ||
                    product.brandName.toLowerCase().contains(query) ||
                    product.category.toLowerCase().contains(query),
              )
              .toList();
    }
    switch (source.sortBy) {
      case 'Price: Low to High':
        products.sort((a, b) => a.price.compareTo(b.price));
      case 'Price: High to Low':
        products.sort((a, b) => b.price.compareTo(a.price));
      case 'Discount':
        products.sort((a, b) => b.discountPercent.compareTo(a.discountPercent));
    }
    return source.copyWith(visibleProducts: products);
  }
}
