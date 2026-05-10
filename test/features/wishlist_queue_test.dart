import 'package:about_me/core/repositories/catalog_repositories.dart';
import 'package:about_me/features/wishlist/application/wishlist_queue.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('WishlistQueue', () {
    test('loads initial favorites', () async {
      final queue = WishlistQueue(
        productRepository: const FixtureProductRepository(),
        wishlistRepository: InMemoryWishlistRepository({'p001'}),
      );

      await queue.runQueuedTasksToCompletion();

      expect(queue.value.favoriteIds, {'p001'});
      expect(queue.value.products.single.id, 'p001');
      queue.dispose();
    });

    test('optimistically toggles a favorite through StateQueue', () async {
      final queue = WishlistQueue(
        productRepository: const FixtureProductRepository(),
        wishlistRepository: InMemoryWishlistRepository(),
      );

      await queue.runQueuedTasksToCompletion();
      queue.toggle('p002');
      await queue.runQueuedTasksToCompletion();

      expect(queue.value.favoriteIds, contains('p002'));
      expect(queue.value.pendingIds, isEmpty);
      expect(queue.value.products.single.id, 'p002');
      queue.dispose();
    });
  });
}
