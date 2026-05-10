library;

import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:visibility_detector/visibility_detector.dart';

import 'package:about_me/core/constants/motion.dart';
import 'package:about_me/core/experiments/analytics_sink.dart';
import 'package:about_me/core/experiments/experiment_service.dart';
import 'package:about_me/core/models.dart';
import 'package:about_me/core/repositories/catalog_repositories.dart';
import 'package:about_me/core/theme/theme.dart';
import 'package:about_me/core/widgets/product_card.dart';
import 'package:about_me/core/widgets/commerce_widgets.dart';
import 'package:about_me/features/home_feed/application/home_feed_bloc.dart';

class HomeFeedScreen extends StatelessWidget {
  const HomeFeedScreen({
    super.key,
    required this.userName,
    required this.audience,
    required this.favoriteIds,
    required this.onProductTap,
    required this.onFavToggle,
  });

  final String userName;
  final String audience;
  final Set<String> favoriteIds;
  final void Function(Product product, String heroTag) onProductTap;
  final void Function(String productId) onFavToggle;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) => HomeFeedBloc(
            feedRepository: context.read<FeedRepository>(),
            experimentService: context.read<ExperimentService>(),
            analytics: context.read<AnalyticsSink>(),
          )..add(const HomeFeedRequested()),
      child: _HomeFeedView(
        userName: userName,
        audience: audience,
        favoriteIds: favoriteIds,
        onProductTap: onProductTap,
        onFavToggle: onFavToggle,
      ),
    );
  }
}

class _HomeFeedView extends StatefulWidget {
  const _HomeFeedView({
    required this.userName,
    required this.audience,
    required this.favoriteIds,
    required this.onProductTap,
    required this.onFavToggle,
  });

  final String userName;
  final String audience;
  final Set<String> favoriteIds;
  final void Function(Product product, String heroTag) onProductTap;
  final void Function(String productId) onFavToggle;

  @override
  State<_HomeFeedView> createState() => _HomeFeedViewState();
}

class _HomeFeedViewState extends State<_HomeFeedView> {
  late final ScrollController _scrollController;
  late final ExperimentService _experimentService;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    _experimentService =
        context.read<ExperimentService>()..addListener(_onExperimentChanged);
  }

  @override
  void dispose() {
    _experimentService.removeListener(_onExperimentChanged);
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onExperimentChanged() {
    context.read<HomeFeedBloc>().add(const HomeFeedExperimentChanged());
  }

  void _onScroll() {
    context.read<HomeFeedBloc>().add(
      HomeFeedScrolled(_scrollController.offset, DateTime.now()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeFeedBloc, HomeFeedState>(
      buildWhen:
          (previous, current) =>
              previous.sections != current.sections ||
              previous.isLoading != current.isLoading ||
              previous.lastError != current.lastError ||
              previous.variant != current.variant,
      builder: (context, state) {
        return CustomScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            _HomeAppBar(userName: widget.userName, audience: widget.audience),
            const _BrandLogoRail(),
            if (state.lastError != null)
              SliverFillRemaining(
                child: EmptyState(
                  icon: Icons.wifi_off_rounded,
                  title: 'Feed unavailable',
                  message: state.lastError!,
                ),
              )
            else
              ...state.sections.asMap().entries.map((entry) {
                return _renderSection(entry.value, entry.key);
              }),
            const SliverPadding(padding: EdgeInsets.only(bottom: 108)),
          ],
        );
      },
    );
  }

  Widget _renderSection(FeedSection section, int index) {
    return switch (section) {
      EditorialBannerSection section => _EditorialBanner(
        section: section,
        index: index,
      ),
      ProductGridSection section => _ProductRail(
        section: section,
        favoriteIds: widget.favoriteIds,
        onProductTap: widget.onProductTap,
        onFavToggle: widget.onFavToggle,
        index: index,
      ),
      DropRowSection section => _DropRail(section: section, index: index),
      OutfitCardSection section => _OutfitCard(
        section: section,
        onProductTap: widget.onProductTap,
        index: index,
      ),
      LiveEventSection section => _LiveEventRail(
        section: section,
        index: index,
      ),
      CreatorStripSection section => _CreatorRail(
        section: section,
        index: index,
      ),
    };
  }
}

class _HomeAppBar extends StatelessWidget {
  const _HomeAppBar({required this.userName, required this.audience});

  final String userName;
  final String audience;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 14, 24, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: _AudienceTabs(selected: audience)),
                  const SizedBox(width: 12),
                  _HeaderIcon(icon: Icons.toll_rounded, badge: true),
                  const SizedBox(width: 10),
                  const _HeaderIcon(icon: Icons.notifications_none_rounded),
                ],
              ),
              const SizedBox(height: 22),
              _SearchPill(userName: userName),
            ],
          ),
        ),
      ),
    );
  }
}

class _AudienceTabs extends StatelessWidget {
  const _AudienceTabs({required this.selected});

  final String selected;

  @override
  Widget build(BuildContext context) {
    const tabs = ['Women', 'Men', 'Kids'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: tabs
            .map((tab) {
              final active = selected.toLowerCase() == tab.toLowerCase();
              return Padding(
                padding: const EdgeInsets.only(right: 22),
                child: Text(
                  tab,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.headlineLarge.copyWith(
                    color: active ? AppColors.brand : AppColors.subtleLight,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              );
            })
            .toList(growable: false),
      ),
    );
  }
}

class _HeaderIcon extends StatelessWidget {
  const _HeaderIcon({required this.icon, this.badge = false});

  final IconData icon;
  final bool badge;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(icon, size: 29, color: AppColors.brand),
        if (badge)
          Positioned(
            top: -1,
            right: -1,
            child: Container(
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                color: AppColors.accent,
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }
}

class _SearchPill extends StatelessWidget {
  const _SearchPill({required this.userName});

  final String userName;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F3F5),
        borderRadius: AppSpacing.borderRadiusXl,
      ),
      child: Row(
        children: [
          const Icon(Icons.search_rounded, color: AppColors.brand, size: 27),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              'Search $userName\'s next look...',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.bodyLarge.copyWith(
                color: AppColors.subtleLight,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandLogoRail extends StatelessWidget {
  const _BrandLogoRail();

  static const _brands = ['EA7', 'adidas', 'LLOYD', 'NB', 'ONLY', 'COS'];

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 10, 0, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'FROM OUR COMMUNITY',
              style: AppTypography.labelLarge.copyWith(
                color: const Color(0xFF585A60),
                fontWeight: FontWeight.w900,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Popular brands',
              style: AppTypography.headlineLarge.copyWith(
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 64,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: _brands.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final selected = index == 1;
                  return AnimatedContainer(
                    duration: Motion.fast,
                    width: 78,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: selected ? AppColors.brand : Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.borderLight),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Text(
                      _brands[index],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.titleMedium.copyWith(
                        color: selected ? Colors.white : AppColors.brand,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ).animate().fadeIn(duration: Motion.medium),
    );
  }
}

class _SectionImpression extends StatelessWidget {
  const _SectionImpression({required this.section, required this.child});

  final FeedSection section;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: ValueKey('feed-section-${section.id}'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction >= 0.5) {
          context.read<HomeFeedBloc>().add(
            HomeFeedSectionImpressed(section.id),
          );
        }
      },
      child: child,
    );
  }
}

class _EditorialBanner extends StatelessWidget {
  const _EditorialBanner({required this.section, required this.index});

  final EditorialBannerSection section;
  final int index;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: _SectionImpression(
        section: section,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 10),
          child: RepaintBoundary(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: AnimatedContainer(
                    duration: Motion.fast,
                    curve: Motion.standard,
                    height: 430,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CachedNetworkImage(
                          imageUrl: section.imageUrl,
                          fit: BoxFit.cover,
                          placeholder:
                              (_, __) => Container(
                                color: Theme.of(context).ext.shimmerBase,
                              ),
                        ),
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: AppColors.heroOverlay,
                          ),
                        ),
                        Positioned(
                          top: 20,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: AppSpacing.borderRadiusXl,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    blurRadius: 14,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Text(
                                'FROM OUR CURATED EDIT',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.labelSmall.copyWith(
                                  color: AppColors.brand,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 26,
                          right: 26,
                          bottom: 30,
                          child: AnimatedOpacity(
                            duration: Motion.fast,
                            opacity: 1,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  section.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.displayMedium.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  section.subtitle,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.bodyLarge.copyWith(
                                    color: Colors.white.withValues(alpha: 0.82),
                                  ),
                                ),
                                const SizedBox(height: 18),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 11,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: AppSpacing.borderRadiusXl,
                                  ),
                                  child: Text(
                                    section.ctaText,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTypography.titleMedium.copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
              .animate()
              .fadeIn(
                duration: Motion.slow,
                delay: Duration(milliseconds: index * 70),
              )
              .slideY(begin: 0.04, end: 0, curve: Motion.standard),
        ),
      ),
    );
  }
}

class _ProductRail extends StatelessWidget {
  const _ProductRail({
    required this.section,
    required this.favoriteIds,
    required this.onProductTap,
    required this.onFavToggle,
    required this.index,
  });

  final ProductGridSection section;
  final Set<String> favoriteIds;
  final void Function(Product product, String heroTag) onProductTap;
  final void Function(String productId) onFavToggle;
  final int index;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: _SectionImpression(
        section: section,
        child: RepaintBoundary(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(title: section.title),
              SizedBox(
                height: 386,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(left: 24, right: 12),
                  itemCount: section.products.length,
                  itemBuilder: (context, itemIndex) {
                    final rawProduct = section.products[itemIndex];
                    final product = rawProduct.copyWith(
                      isFavorite: favoriteIds.contains(rawProduct.id),
                    );
                    final heroTag = 'feed_${section.id}_${product.id}';
                    return SizedBox(
                      width: 174,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: ProductCard(
                          product: product,
                          heroTag: heroTag,
                          onTap: () {
                            context.read<HomeFeedBloc>().add(
                              HomeFeedProductClicked(section.id, product.id),
                            );
                            onProductTap(product, heroTag);
                          },
                          onFavToggle: () => onFavToggle(product.id),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ).animate().fadeIn(
            duration: Motion.medium,
            delay: Duration(milliseconds: index * 60),
          ),
        ),
      ),
    );
  }
}

class _DropRail extends StatelessWidget {
  const _DropRail({required this.section, required this.index});

  final DropRowSection section;
  final int index;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: _SectionImpression(
        section: section,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(title: section.title, action: 'Limited drops'),
            SizedBox(
              height: 226,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 24, right: 12),
                itemCount: section.drops.length,
                itemBuilder:
                    (context, index) => _DropCard(drop: section.drops[index]),
              ),
            ),
          ],
        ).animate().fadeIn(
          duration: Motion.medium,
          delay: Duration(milliseconds: index * 60),
        ),
      ),
    );
  }
}

class _DropCard extends StatefulWidget {
  const _DropCard({required this.drop});

  final DropItem drop;

  @override
  State<_DropCard> createState() => _DropCardState();
}

class _DropCardState extends State<_DropCard> {
  Timer? _timer;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _remaining = widget.drop.timeUntilDrop;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _remaining = widget.drop.timeUntilDrop);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _countdown {
    if (_remaining.isNegative) return 'LIVE NOW';
    final days = _remaining.inDays;
    final hours = _remaining.inHours % 24;
    final minutes = _remaining.inMinutes % 60;
    if (days > 0) return '${days}d ${hours}h ${minutes}m';
    final seconds = _remaining.inSeconds % 60;
    return '${hours.toString().padLeft(2, '0')}:'
        '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 168,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: AppSpacing.borderRadiusLg,
            child: Stack(
              children: [
                CachedNetworkImage(
                  imageUrl: widget.drop.imageUrl,
                  fit: BoxFit.cover,
                  height: 136,
                  width: 168,
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(gradient: AppColors.heroOverlay),
                  ),
                ),
                Positioned(
                  left: 10,
                  right: 10,
                  bottom: 10,
                  child: Text(
                    _countdown,
                    style: AppTypography.labelLarge.copyWith(
                      color: Colors.white,
                      fontFeatures: [const FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.drop.brandName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.labelSmall.copyWith(color: theme.ext.subtle),
          ),
          Text(
            widget.drop.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.titleMedium,
          ),
        ],
      ),
    );
  }
}

class _OutfitCard extends StatelessWidget {
  const _OutfitCard({
    required this.section,
    required this.onProductTap,
    required this.index,
  });

  final OutfitCardSection section;
  final void Function(Product product, String heroTag) onProductTap;
  final int index;

  @override
  Widget build(BuildContext context) {
    const imageHeight = 414.0;
    return SliverToBoxAdapter(
      child: _SectionImpression(
        section: section,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(title: section.title, action: 'Tap the look'),
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: AnimatedContainer(
                  duration: Motion.fast,
                  curve: Motion.standard,
                  height: imageHeight,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return Stack(
                        fit: StackFit.expand,
                        children: [
                          CachedNetworkImage(
                            imageUrl: section.imageUrl,
                            fit: BoxFit.cover,
                          ),
                          ...section.hotspots.asMap().entries.map((entry) {
                            final hotspot = entry.value;
                            return _HotspotDot(
                              hotspot: hotspot,
                              delay: entry.key,
                              viewportSize: Size(
                                constraints.maxWidth,
                                imageHeight,
                              ),
                              onTap:
                                  () => onProductTap(
                                    hotspot.product,
                                    'outfit_${section.id}_${hotspot.product.id}',
                                  ),
                            );
                          }),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          ).animate().fadeIn(
            duration: Motion.medium,
            delay: Duration(milliseconds: index * 60),
          ),
        ),
      ),
    );
  }
}

class _HotspotDot extends StatelessWidget {
  const _HotspotDot({
    required this.hotspot,
    required this.onTap,
    required this.delay,
    required this.viewportSize,
  });

  final Hotspot hotspot;
  final VoidCallback onTap;
  final int delay;
  final Size viewportSize;

  @override
  Widget build(BuildContext context) {
    final maxLeft = (viewportSize.width - 104).clamp(8.0, double.infinity);
    final maxTop = (viewportSize.height - 44).clamp(8.0, double.infinity);
    final left =
        (hotspot.xPercent * viewportSize.width - 48)
            .clamp(8.0, maxLeft)
            .toDouble();
    final top =
        (hotspot.yPercent * viewportSize.height - 16)
            .clamp(8.0, maxTop)
            .toDouble();
    return Positioned(
      left: left,
      top: top,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.96),
            borderRadius: AppSpacing.borderRadiusXl,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  color: AppColors.brand,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                'EUR ${hotspot.product.price.toStringAsFixed(0)}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.labelSmall.copyWith(color: Colors.black87),
              ),
            ],
          ),
        ).animate().fadeIn(
          delay: Duration(milliseconds: 220 + delay * 120),
          duration: Motion.medium,
        ),
      ),
    );
  }
}

class _LiveEventRail extends StatelessWidget {
  const _LiveEventRail({required this.section, required this.index});

  final LiveEventSection section;
  final int index;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: _SectionImpression(
        section: section,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(title: section.title, action: 'Static preview'),
            SizedBox(
              height: 216,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 24, right: 12),
                itemCount: section.events.length,
                itemBuilder: (context, itemIndex) {
                  final event = section.events[itemIndex];
                  return _LiveEventCard(event: event);
                },
              ),
            ),
          ],
        ).animate().fadeIn(
          duration: Motion.medium,
          delay: Duration(milliseconds: index * 60),
        ),
      ),
    );
  }
}

class _LiveEventCard extends StatelessWidget {
  const _LiveEventCard({required this.event});

  final LiveEvent event;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 156,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: AppSpacing.borderRadiusLg,
            child: Stack(
              children: [
                CachedNetworkImage(
                  imageUrl: event.imageUrl,
                  fit: BoxFit.cover,
                  height: 134,
                  width: 156,
                ),
                if (event.isLive)
                  Positioned(top: 10, left: 10, child: _LiveBadge()),
                Positioned(
                  bottom: 10,
                  left: 10,
                  child: _ViewerBadge(viewers: event.viewers),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            event.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.titleMedium,
          ),
          Text(
            event.hostName,
            style: AppTypography.bodySmall.copyWith(color: theme.ext.subtle),
          ),
        ],
      ),
    );
  }
}

class _LiveBadge extends StatefulWidget {
  @override
  State<_LiveBadge> createState() => _LiveBadgeState();
}

class _LiveBadgeState extends State<_LiveBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Motion.livePulse)
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.brand.withValues(
              alpha: 0.82 + _controller.value * 0.18,
            ),
            borderRadius: AppSpacing.borderRadiusSm,
          ),
          child: Text(
            'LIVE',
            style: AppTypography.labelSmall.copyWith(color: Colors.white),
          ),
        );
      },
    );
  }
}

class _ViewerBadge extends StatelessWidget {
  const _ViewerBadge({required this.viewers});

  final int viewers;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.58),
        borderRadius: AppSpacing.borderRadiusSm,
      ),
      child: Text(
        '$viewers watching',
        style: AppTypography.labelSmall.copyWith(color: Colors.white),
      ),
    );
  }
}

class _CreatorRail extends StatelessWidget {
  const _CreatorRail({required this.section, required this.index});

  final CreatorStripSection section;
  final int index;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: _SectionImpression(
        section: section,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(title: section.title),
            SizedBox(
              height: 116,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 24, right: 12),
                itemCount: section.creators.length,
                itemBuilder: (context, itemIndex) {
                  final creator = section.creators[itemIndex];
                  return Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Column(
                      children: [
                        Container(
                          width: 68,
                          height: 68,
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: AppColors.brandGradient,
                          ),
                          child: ClipOval(
                            child: CachedNetworkImage(
                              imageUrl: creator.avatarUrl,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 7),
                        SizedBox(
                          width: 76,
                          child: Text(
                            creator.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: AppTypography.labelSmall,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ).animate().fadeIn(
          duration: Motion.medium,
          delay: Duration(milliseconds: index * 60),
        ),
      ),
    );
  }
}
