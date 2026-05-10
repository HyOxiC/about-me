library;

import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:about_me/core/constants/motion.dart';
import 'package:about_me/core/mock_data.dart';
import 'package:about_me/core/models.dart';
import 'package:about_me/core/theme/theme.dart';
import 'package:about_me/core/widgets/heart_button.dart';
import 'package:about_me/core/widgets/product_card.dart';
import 'package:about_me/features/pdp/application/pdp_cubit.dart';

class PdpScreen extends StatefulWidget {
  const PdpScreen({
    super.key,
    required this.product,
    required this.isFavorite,
    required this.onFavToggle,
    this.heroTag,
  });

  final Product product;
  final bool isFavorite;
  final VoidCallback onFavToggle;
  final String? heroTag;

  @override
  State<PdpScreen> createState() => _PdpScreenState();
}

class _PdpScreenState extends State<PdpScreen> {
  late PageController _galleryController;

  @override
  void initState() {
    super.initState();
    _galleryController = PageController();
  }

  @override
  void dispose() {
    _galleryController.dispose();
    super.dispose();
  }

  List<Product> get _completeTheLook {
    return MockData.products
        .where(
          (p) =>
              p.id != widget.product.id &&
              p.category != widget.product.category,
        )
        .take(6)
        .toList();
  }

  List<Product> get _similarProducts {
    return MockData.products
        .where(
          (p) =>
              p.id != widget.product.id &&
              p.category == widget.product.category,
        )
        .take(4)
        .toList();
  }

  Color _getColorFromString(String colorStr) {
    switch (colorStr.toLowerCase()) {
      case 'black':
        return Colors.black;
      case 'white':
        return Colors.white;
      case 'silver':
        return Colors.grey.shade300;
      case 'gold':
        return AppColors.accent;
      case 'red':
        return Colors.red;
      case 'blue':
        return Colors.blue;
      case 'green':
        return Colors.green;
      case 'pink':
        return Colors.pink;
      case 'beige':
        return const Color(0xFFF5F5DC);
      case 'brown':
        return Colors.brown;
      case 'grey':
        return Colors.grey;
      default:
        return Colors.transparent;
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return BlocProvider(
      create:
          (_) => PdpCubit(
            initialSize: product.sizes.isNotEmpty ? product.sizes.first : null,
            initialColor:
                product.colors.isNotEmpty ? product.colors.first : null,
            isFavorite: widget.isFavorite,
          ),
      child: BlocBuilder<PdpCubit, PdpState>(
        builder: (context, pdpState) {
          final theme = Theme.of(context);
          return Scaffold(
            body: Stack(
              children: [
                CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height: MediaQuery.of(context).size.height * 0.65,
                        child: Stack(
                          children: [
                            ShaderMask(
                              shaderCallback: (bounds) {
                                return const LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.black,
                                    Colors.black,
                                    Colors.transparent,
                                  ],
                                  stops: [0.0, 0.75, 1.0],
                                ).createShader(bounds);
                              },
                              blendMode: BlendMode.dstIn,
                              child: PageView.builder(
                                controller: _galleryController,
                                onPageChanged:
                                    context.read<PdpCubit>().galleryChanged,
                                itemCount: product.imageUrls.length,
                                itemBuilder: (context, index) {
                                  final imageWidget = CachedNetworkImage(
                                    imageUrl: product.imageUrls[index],
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    height:
                                        MediaQuery.of(context).size.height *
                                        0.65,
                                  );
                                  if (index == 0 && widget.heroTag != null) {
                                    return Hero(
                                      tag: widget.heroTag!,
                                      child: imageWidget,
                                    );
                                  }
                                  return imageWidget;
                                },
                              ),
                            ),
                            Positioned(
                              top: MediaQuery.of(context).padding.top + 8,
                              left: 12,
                              child: _CircleButton(
                                icon: Icons.arrow_back_rounded,
                                onTap: () => Navigator.of(context).pop(),
                              ),
                            ),
                            Positioned(
                              top: MediaQuery.of(context).padding.top + 8,
                              right: 12,
                              child: _CircleButton(
                                icon: Icons.share_rounded,
                                onTap: () {},
                              ),
                            ),
                            if (product.imageUrls.length > 1)
                              Positioned(
                                bottom: 16,
                                left: 0,
                                right: 0,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: List.generate(
                                    product.imageUrls.length,
                                    (i) => AnimatedContainer(
                                      duration: Motion.fast,
                                      width:
                                          i == pdpState.galleryIndex ? 24 : 8,
                                      height: 8,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            i == pdpState.galleryIndex
                                                ? Colors.white
                                                : Colors.white54,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            if (product.hasDiscount)
                              Positioned(
                                top: MediaQuery.of(context).padding.top + 8,
                                left: 56,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.brand,
                                    borderRadius: AppSpacing.borderRadiusSm,
                                  ),
                                  child: Text(
                                    '-${product.discountPercent}%',
                                    style: AppTypography.labelSmall.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),

                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.brandName.toUpperCase(),
                              style: AppTypography.labelLarge.copyWith(
                                color: theme.ext.subtle,
                                letterSpacing: 1.2,
                              ),
                            ).animate().fadeIn(duration: Motion.medium),
                            const SizedBox(height: 4),

                            Text(
                              product.name,
                              style: AppTypography.headlineLarge,
                            ).animate().fadeIn(
                              delay: 50.ms,
                              duration: Motion.medium,
                            ),
                            const SizedBox(height: 12),

                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 10,
                              children: [
                                Text(
                                  'EUR ${product.price.toStringAsFixed(2)}',
                                  style: AppTypography.headlineMedium.copyWith(
                                    color:
                                        product.hasDiscount
                                            ? AppColors.brand
                                            : null,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                if (product.hasDiscount)
                                  Text(
                                    'EUR ${product.originalPrice!.toStringAsFixed(2)}',
                                    style: AppTypography.bodyLarge.copyWith(
                                      color: theme.ext.subtle,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                              ],
                            ).animate().fadeIn(
                              delay: 100.ms,
                              duration: Motion.medium,
                            ),
                            const SizedBox(height: 6),

                            if (product.confidenceLabel != null)
                              ConfidenceBadge(label: product.confidenceLabel!),

                            const SizedBox(height: 20),

                            if (product.colors.isNotEmpty) ...[
                              Text('Color', style: AppTypography.titleMedium),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                children:
                                    product.colors.map((color) {
                                      final isSelected =
                                          pdpState.selectedColor == color;
                                      return GestureDetector(
                                        onTap:
                                            () => context
                                                .read<PdpCubit>()
                                                .colorSelected(color),
                                        child: AnimatedContainer(
                                          duration: Motion.fast,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            color:
                                                isSelected
                                                    ? AppColors.brand
                                                        .withValues(alpha: 0.1)
                                                    : Colors.transparent,
                                            border: Border.all(
                                              color:
                                                  isSelected
                                                      ? AppColors.brand
                                                      : theme.ext.border,
                                              width: isSelected ? 2 : 1,
                                            ),
                                            borderRadius:
                                                AppSpacing.borderRadiusMd,
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              if (_getColorFromString(color) !=
                                                  Colors.transparent) ...[
                                                Container(
                                                  width: 14,
                                                  height: 14,
                                                  decoration: BoxDecoration(
                                                    color: _getColorFromString(
                                                      color,
                                                    ),
                                                    shape: BoxShape.circle,
                                                    border: Border.all(
                                                      color: theme.ext.border,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 6),
                                              ],
                                              Text(
                                                color,
                                                style: AppTypography.bodyMedium
                                                    .copyWith(
                                                      color:
                                                          isSelected
                                                              ? AppColors.brand
                                                              : null,
                                                      fontWeight:
                                                          isSelected
                                                              ? FontWeight.w600
                                                              : FontWeight.w400,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    }).toList(),
                              ),
                              const SizedBox(height: 20),
                            ],

                            if (product.sizes.isNotEmpty) ...[
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Size',
                                    style: AppTypography.titleMedium,
                                  ),
                                  Text(
                                    'Size guide',
                                    style: AppTypography.bodySmall.copyWith(
                                      color: AppColors.brand,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children:
                                    product.sizes.map((size) {
                                      final isSelected =
                                          pdpState.selectedSize == size;
                                      return GestureDetector(
                                        onTap:
                                            () => context
                                                .read<PdpCubit>()
                                                .sizeSelected(size),
                                        child: AnimatedContainer(
                                          duration: Motion.fast,
                                          width: 54,
                                          height: 44,
                                          decoration: BoxDecoration(
                                            color:
                                                isSelected
                                                    ? AppColors.brand
                                                    : Colors.transparent,
                                            border: Border.all(
                                              color:
                                                  isSelected
                                                      ? AppColors.brand
                                                      : theme.ext.border,
                                              width: isSelected ? 2 : 1,
                                            ),
                                            borderRadius:
                                                AppSpacing.borderRadiusMd,
                                          ),
                                          child: Center(
                                            child: Text(
                                              size,
                                              style: AppTypography.titleMedium
                                                  .copyWith(
                                                    color:
                                                        isSelected
                                                            ? Colors.white
                                                            : null,
                                                  ),
                                            ),
                                          ),
                                        ),
                                      );
                                    }).toList(),
                              ),
                              const SizedBox(height: 20),
                            ],

                            Text(
                              'Description',
                              style: AppTypography.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              product.description,
                              style: AppTypography.bodyMedium.copyWith(
                                color: theme.ext.subtle,
                                height: 1.6,
                              ),
                            ),

                            const SizedBox(height: 32),

                            if (_completeTheLook.isNotEmpty) ...[
                              Text(
                                'Complete the Look',
                                style: AppTypography.headlineMedium,
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                height: 220,
                                child: RepaintBoundary(
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: _completeTheLook.length,
                                    itemBuilder: (context, i) {
                                      final p = _completeTheLook[i];
                                      return Container(
                                        width: 150,
                                        margin: const EdgeInsets.only(
                                          right: 12,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  AppSpacing.borderRadiusMd,
                                              child: CachedNetworkImage(
                                                imageUrl: p.imageUrls.first,
                                                fit: BoxFit.cover,
                                                height: 150,
                                                width: 150,
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              p.brandName,
                                              style: AppTypography.labelSmall
                                                  .copyWith(
                                                    color: theme.ext.subtle,
                                                  ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            Text(
                                              'EUR ${p.price.toStringAsFixed(2)}',
                                              style: AppTypography.priceRegular
                                                  .copyWith(fontSize: 13),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),
                            ],

                            if (_similarProducts.isNotEmpty) ...[
                              Text(
                                'Similar Products',
                                style: AppTypography.headlineMedium,
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                height: 220,
                                child: RepaintBoundary(
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: _similarProducts.length,
                                    itemBuilder: (context, i) {
                                      final p = _similarProducts[i];
                                      return Container(
                                        width: 150,
                                        margin: const EdgeInsets.only(
                                          right: 12,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  AppSpacing.borderRadiusMd,
                                              child: CachedNetworkImage(
                                                imageUrl: p.imageUrls.first,
                                                fit: BoxFit.cover,
                                                height: 150,
                                                width: 150,
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              p.brandName,
                                              style: AppTypography.labelSmall
                                                  .copyWith(
                                                    color: theme.ext.subtle,
                                                  ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            Text(
                                              'EUR ${p.price.toStringAsFixed(2)}',
                                              style: AppTypography.priceRegular
                                                  .copyWith(fontSize: 13),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ],

                            const SizedBox(height: 100),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: ClipRect(
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                          child: Container(
                            padding: EdgeInsets.fromLTRB(
                              16,
                              12,
                              16,
                              MediaQuery.of(context).padding.bottom + 12,
                            ),
                            decoration: BoxDecoration(
                              color: theme.ext.glass,
                              border: Border(
                                top: BorderSide(
                                  color: theme.ext.glassBorder,
                                  width: 0.5,
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                HeartButton(
                                  isFavorite: pdpState.isFavorite,
                                  onToggle: () {
                                    context.read<PdpCubit>().favoriteToggled();
                                    widget.onFavToggle();
                                  },
                                  size: 26,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: SizedBox(
                                    height: 52,
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.brand,
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              AppSpacing.borderRadiusMd,
                                        ),
                                        textStyle: AppTypography.titleLarge,
                                      ),
                                      child: const Text('Add to Bag'),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                      .animate()
                      .fadeIn(delay: 300.ms, duration: Motion.medium)
                      .slideY(begin: 0.3, end: 0, curve: Motion.standard),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.9),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
            ),
          ],
        ),
        child: Icon(icon, size: 22),
      ),
    );
  }
}
