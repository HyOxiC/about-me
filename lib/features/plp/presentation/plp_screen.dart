library;

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import 'package:about_me/core/constants/motion.dart';
import 'package:about_me/core/models.dart';
import 'package:about_me/core/repositories/catalog_repositories.dart';
import 'package:about_me/core/theme/theme.dart';
import 'package:about_me/core/widgets/product_card.dart';
import 'package:about_me/core/widgets/commerce_widgets.dart';
import 'package:about_me/features/plp/application/plp_bloc.dart';

class PlpScreen extends StatelessWidget {
  const PlpScreen({
    super.key,
    required this.favoriteIds,
    required this.onProductTap,
    required this.onFavToggle,
  });

  final Set<String> favoriteIds;
  final void Function(Product product, String heroTag) onProductTap;
  final void Function(String productId) onFavToggle;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) =>
              PlpBloc(productRepository: context.read<ProductRepository>())
                ..add(const PlpRequested()),
      child: _PlpView(
        favoriteIds: favoriteIds,
        onProductTap: onProductTap,
        onFavToggle: onFavToggle,
      ),
    );
  }
}

class _PlpView extends StatelessWidget {
  const _PlpView({
    required this.favoriteIds,
    required this.onProductTap,
    required this.onFavToggle,
  });

  final Set<String> favoriteIds;
  final void Function(Product product, String heroTag) onProductTap;
  final void Function(String productId) onFavToggle;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlpBloc, PlpState>(
      builder: (context, state) {
        return CustomScrollView(
          slivers: [
            _SearchAppBar(query: state.query),
            SliverPersistentHeader(
              pinned: true,
              delegate: _FilterHeaderDelegate(state: state),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Text(
                  '${state.visibleProducts.length} considered pieces',
                  style: AppTypography.bodySmall.copyWith(
                    color: Theme.of(context).ext.subtle,
                  ),
                ),
              ),
            ),
            if (state.visibleProducts.isEmpty && !state.isLoading)
              const SliverFillRemaining(
                child: EmptyState(
                  icon: Icons.search_off_rounded,
                  title: 'Nothing matched',
                  message: 'Try a broader search or clear the active filter.',
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.all(12),
                sliver: SliverMasonryGrid.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 12,
                  childCount: state.visibleProducts.length,
                  itemBuilder: (context, index) {
                    final rawProduct = state.visibleProducts[index];
                    final product = rawProduct.copyWith(
                      isFavorite: favoriteIds.contains(rawProduct.id),
                    );
                    final heroTag = 'plp_${product.id}';
                    return ProductCard(
                          product: product,
                          heroTag: heroTag,
                          onTap: () => onProductTap(product, heroTag),
                          onFavToggle: () => onFavToggle(product.id),
                        )
                        .animate()
                        .fadeIn(
                          delay: Duration(milliseconds: 40 * (index % 6)),
                          duration: Motion.medium,
                        )
                        .slideY(
                          begin: 0.05,
                          end: 0,
                          delay: Duration(milliseconds: 40 * (index % 6)),
                          curve: Motion.standard,
                        );
                  },
                ),
              ),
            const SliverPadding(padding: EdgeInsets.only(bottom: 108)),
          ],
        );
      },
    );
  }
}

class _SearchAppBar extends StatelessWidget {
  const _SearchAppBar({required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverAppBar(
      floating: true,
      snap: true,
      backgroundColor: Colors.transparent,
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            color: theme.scaffoldBackgroundColor.withValues(alpha: 0.78),
          ),
        ),
      ),
      title: Text('Shop', style: AppTypography.headlineLarge),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(58),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: TextField(
            onChanged:
                (value) => context.read<PlpBloc>().add(PlpQueryChanged(value)),
            decoration: InputDecoration(
              hintText: 'Search products, brands',
              hintStyle: AppTypography.bodyMedium.copyWith(
                color: theme.ext.subtle,
              ),
              prefixIcon: Icon(
                Icons.search_rounded,
                color: theme.ext.subtle,
                size: 22,
              ),
              suffixIcon:
                  query.isNotEmpty
                      ? IconButton(
                        onPressed:
                            () => context.read<PlpBloc>().add(
                              const PlpQueryChanged(''),
                            ),
                        icon: Icon(
                          Icons.close_rounded,
                          color: theme.ext.subtle,
                          size: 20,
                        ),
                      )
                      : null,
              filled: true,
              fillColor: theme.colorScheme.surface.withValues(alpha: 0.72),
              border: OutlineInputBorder(
                borderRadius: AppSpacing.borderRadiusLg,
                borderSide: BorderSide(color: theme.ext.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: AppSpacing.borderRadiusLg,
                borderSide: BorderSide(color: theme.ext.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: AppSpacing.borderRadiusLg,
                borderSide: const BorderSide(
                  color: AppColors.brand,
                  width: 1.5,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 13,
              ),
              isDense: true,
            ),
            style: AppTypography.bodyMedium,
          ),
        ),
      ),
    );
  }
}

class _FilterHeaderDelegate extends SliverPersistentHeaderDelegate {
  _FilterHeaderDelegate({required this.state});

  final PlpState state;

  @override
  double get maxExtent => 60;

  @override
  double get minExtent => 60;

  @override
  bool shouldRebuild(covariant _FilterHeaderDelegate oldDelegate) =>
      oldDelegate.state != state;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor.withValues(alpha: 0.96),
        border: Border(bottom: BorderSide(color: theme.ext.border, width: 0.5)),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: _SortChip(sortBy: state.sortBy),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 4),
              itemCount: state.categories.length,
              itemBuilder: (context, index) {
                final category = state.categories[index];
                final selected = state.selectedCategory == category;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: _FilterChip(
                    label: category,
                    selected: selected,
                    onTap:
                        () => context.read<PlpBloc>().add(
                          PlpCategoryChanged(category),
                        ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SortChip extends StatelessWidget {
  const _SortChip({required this.sortBy});

  final String sortBy;

  static const _options = [
    'Relevance',
    'Price: Low to High',
    'Price: High to Low',
    'Discount',
  ];

  @override
  Widget build(BuildContext context) {
    final selected = sortBy != 'Relevance';
    return _FilterChip(
      label: sortBy,
      selected: selected,
      icon: Icons.sort_rounded,
      onTap:
          () => showModalBottomSheet<void>(
            context: context,
            backgroundColor: Theme.of(context).colorScheme.surface,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
            ),
            builder: (sheetContext) {
              return SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Theme.of(context).ext.border,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text('Sort by', style: AppTypography.headlineSmall),
                      const SizedBox(height: 8),
                      ..._options.map((option) {
                        final active = sortBy == option;
                        return ListTile(
                          leading: Icon(
                            active
                                ? Icons.check_circle_rounded
                                : Icons.circle_outlined,
                            color:
                                active
                                    ? AppColors.brand
                                    : Theme.of(context).ext.subtle,
                          ),
                          title: Text(option, style: AppTypography.bodyLarge),
                          onTap: () {
                            context.read<PlpBloc>().add(PlpSortChanged(option));
                            Navigator.pop(sheetContext);
                          },
                        );
                      }),
                    ],
                  ),
                ),
              );
            },
          ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: Motion.fast,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            gradient: selected ? AppColors.brandGradient : null,
            color: selected ? null : theme.colorScheme.surface,
            border: Border.all(
              color: selected ? Colors.transparent : theme.ext.border,
            ),
            borderRadius: AppSpacing.borderRadiusXl,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 15,
                  color: selected ? Colors.white : theme.ext.subtle,
                ),
                const SizedBox(width: 5),
              ],
              Text(
                label,
                style: AppTypography.labelSmall.copyWith(
                  color: selected ? Colors.white : theme.colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
