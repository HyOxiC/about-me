library;

import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import 'package:about_me/core/models.dart';
import 'package:about_me/core/theme/theme.dart';
import 'package:about_me/core/widgets/heart_button.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.heroTag,
    required this.onTap,
    required this.onFavToggle,
  });

  final Product product;
  final String heroTag;
  final VoidCallback onTap;
  final VoidCallback onFavToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: RepaintBoundary(
        child: Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.borderLight),
            boxShadow: [
              BoxShadow(
                color: theme.ext.cardShadow,
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AspectRatio(
                  aspectRatio: 0.8,
                  child: Hero(
                    tag: heroTag,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Container(color: theme.ext.surface2),
                        CachedNetworkImage(
                          imageUrl: product.imageUrls.first,
                          fit: BoxFit.cover,
                          memCacheWidth: 700,
                          placeholder:
                              (_, __) => Shimmer.fromColors(
                                baseColor: theme.ext.shimmerBase,
                                highlightColor: theme.ext.shimmerHighlight,
                                child: Container(color: theme.ext.shimmerBase),
                              ),
                          errorWidget:
                              (_, __, ___) => Container(
                                color: theme.ext.surface2,
                                child: Icon(
                                  Icons.image_outlined,
                                  color: theme.ext.subtle,
                                ),
                              ),
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: _FloatingCircle(
                            child: HeartButton(
                              isFavorite: product.isFavorite,
                              onToggle: onFavToggle,
                              size: 18,
                            ),
                          ),
                        ),
                        if (product.hasDiscount)
                          Positioned(
                            top: 10,
                            left: 10,
                            child: _DiscountBadge(
                              discountPercent: product.discountPercent,
                            ),
                          ),
                        if (product.imageUrls.length > 1)
                          Positioned(
                            right: 10,
                            bottom: 10,
                            child: _ImageCount(count: product.imageUrls.length),
                          ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.brandName.toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.labelSmall.copyWith(
                          color: theme.ext.subtle,
                          fontSize: 10,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.bodyMedium.copyWith(
                          color: theme.colorScheme.onSurface,
                          fontWeight: FontWeight.w700,
                          height: 1.22,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 7,
                        runSpacing: 3,
                        children: [
                          Text(
                            'EUR ${product.price.toStringAsFixed(2)}',
                            style: AppTypography.priceRegular.copyWith(
                              color: AppColors.brand,
                              fontSize: 15,
                            ),
                          ),
                          if (product.hasDiscount)
                            Text(
                              'EUR ${product.originalPrice!.toStringAsFixed(2)}',
                              style: AppTypography.priceStrikethrough.copyWith(
                                color: theme.ext.subtle,
                              ),
                            ),
                        ],
                      ),
                      if (product.confidenceLabel != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: ConfidenceBadge(
                            label: product.confidenceLabel!,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ConfidenceBadge extends StatelessWidget {
  const ConfidenceBadge({super.key, required this.label});

  final ConfidenceLabel label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (color, icon, text) = switch (label) {
      ConfidenceLabel.popularInYourSize => (
        AppColors.popularSize,
        Icons.trending_up_rounded,
        'Popular in your size',
      ),
      ConfidenceLabel.oftenKept => (
        AppColors.lowReturns,
        Icons.verified_rounded,
        'Often kept',
      ),
      ConfidenceLabel.frequentlyRestocked => (
        AppColors.restocked,
        Icons.refresh_rounded,
        'Frequently restocked',
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        border: Border.all(color: color.withValues(alpha: 0.22)),
        borderRadius: AppSpacing.borderRadiusSm,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.labelSmall.copyWith(
                color: theme.colorScheme.onSurface,
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DiscountBadge extends StatelessWidget {
  const _DiscountBadge({required this.discountPercent});

  final int discountPercent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: AppSpacing.borderRadiusXl,
      ),
      child: Text(
        '-$discountPercent%',
        style: AppTypography.labelSmall.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _FloatingCircle extends StatelessWidget {
  const _FloatingCircle({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.9),
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.borderLight),
          ),
          child: Center(child: child),
        ),
      ),
    );
  }
}

class _ImageCount extends StatelessWidget {
  const _ImageCount({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: AppSpacing.borderRadiusSm,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.photo_library_outlined,
            size: 11,
            color: AppColors.brand,
          ),
          const SizedBox(width: 4),
          Text(
            '$count',
            style: AppTypography.labelSmall.copyWith(
              color: AppColors.brand,
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }
}
