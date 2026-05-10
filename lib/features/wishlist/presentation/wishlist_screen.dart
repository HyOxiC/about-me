library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:about_me/core/constants/motion.dart';
import 'package:about_me/core/models.dart';
import 'package:about_me/core/theme/theme.dart';
import 'package:about_me/core/widgets/product_card.dart';
import 'package:about_me/core/widgets/commerce_widgets.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({
    super.key,
    required this.products,
    required this.onProductTap,
    required this.onFavToggle,
  });

  final List<Product> products;
  final void Function(Product product, String heroTag) onProductTap;
  final void Function(String productId) onFavToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          snap: true,
          backgroundColor: theme.scaffoldBackgroundColor,
          title: Row(
            children: [
              Text('Wishlist', style: AppTypography.headlineLarge),
              if (products.isNotEmpty) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.brand.withValues(alpha: 0.12),
                    borderRadius: AppSpacing.borderRadiusXl,
                  ),
                  child: Text(
                    '${products.length}',
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.brand,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        if (products.isEmpty)
          const SliverFillRemaining(
            child: EmptyState(
              icon: Icons.favorite_border_rounded,
              title: 'No saved pieces yet',
              message:
                  'Use the heart on products you want to reconsider later.',
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.all(12),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 12,
                childAspectRatio: 0.48,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final product = products[index];
                final heroTag = 'wishlist_${product.id}';
                return ProductCard(
                      product: product,
                      heroTag: heroTag,
                      onTap: () => onProductTap(product, heroTag),
                      onFavToggle: () => onFavToggle(product.id),
                    )
                    .animate()
                    .fadeIn(
                      delay: Duration(milliseconds: 45 * index),
                      duration: Motion.medium,
                    )
                    .slideY(
                      begin: 0.05,
                      end: 0,
                      delay: Duration(milliseconds: 45 * index),
                      curve: Motion.standard,
                    );
              }, childCount: products.length),
            ),
          ),
        const SliverPadding(padding: EdgeInsets.only(bottom: 108)),
      ],
    );
  }
}
