library;

import 'package:about_me/core/mock_data.dart';
import 'package:about_me/core/models.dart';
import 'package:about_me/core/result/result.dart';

abstract interface class ProductRepository {
  Future<Result<List<Product>>> getProducts();
  Future<Result<Product?>> getProductById(String id);
  Future<Result<List<String>>> getCategories();
  Future<Result<List<String>>> getBrands();
  Future<Result<List<String>>> getStyleTags();
}

abstract interface class FeedRepository {
  Future<Result<List<FeedSection>>> getFeedSections();
}

abstract interface class WishlistRepository {
  Future<Result<Set<String>>> getFavoriteIds();
  Future<Result<void>> saveFavoriteIds(Set<String> ids);
}

abstract interface class PreferencesRepository {
  Future<Result<QuizPreferences?>> getPreferences();
  Future<Result<void>> savePreferences(QuizPreferences preferences);
  Future<Result<void>> clearPreferences();
}

final class FixtureProductRepository implements ProductRepository {
  const FixtureProductRepository();

  @override
  Future<Result<List<String>>> getBrands() async {
    return const Success(MockData.brands);
  }

  @override
  Future<Result<List<String>>> getCategories() async {
    return const Success(MockData.categories);
  }

  @override
  Future<Result<Product?>> getProductById(String id) async {
    final products = MockData.products.where((product) => product.id == id);
    return Success(products.isEmpty ? null : products.first);
  }

  @override
  Future<Result<List<Product>>> getProducts() async {
    return Success(List<Product>.unmodifiable(MockData.products));
  }

  @override
  Future<Result<List<String>>> getStyleTags() async {
    return const Success(MockData.styleTags);
  }
}

final class FixtureFeedRepository implements FeedRepository {
  const FixtureFeedRepository();

  @override
  Future<Result<List<FeedSection>>> getFeedSections() async {
    return Success(List<FeedSection>.unmodifiable(MockData.feedSections()));
  }
}

final class InMemoryWishlistRepository implements WishlistRepository {
  InMemoryWishlistRepository([Set<String>? initialIds])
    : _ids = {...?initialIds};

  Set<String> _ids;

  @override
  Future<Result<Set<String>>> getFavoriteIds() async {
    return Success(Set<String>.unmodifiable(_ids));
  }

  @override
  Future<Result<void>> saveFavoriteIds(Set<String> ids) async {
    _ids = {...ids};
    return const Success<void>(null);
  }
}

final class InMemoryPreferencesRepository implements PreferencesRepository {
  QuizPreferences? _preferences;

  @override
  Future<Result<void>> clearPreferences() async {
    _preferences = null;
    return const Success<void>(null);
  }

  @override
  Future<Result<QuizPreferences?>> getPreferences() async {
    return Success(_preferences);
  }

  @override
  Future<Result<void>> savePreferences(QuizPreferences preferences) async {
    _preferences = preferences;
    return const Success<void>(null);
  }
}
