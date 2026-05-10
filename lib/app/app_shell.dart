library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:with_bloc/with_bloc.dart';

import 'package:about_me/app/app_shell_cubit.dart';
import 'package:about_me/core/models.dart';
import 'package:about_me/core/repositories/catalog_repositories.dart';
import 'package:about_me/core/widgets/commerce_widgets.dart';
import 'package:about_me/features/home_feed/presentation/home_feed_screen.dart';
import 'package:about_me/features/pdp/presentation/pdp_screen.dart';
import 'package:about_me/features/plp/presentation/plp_screen.dart';
import 'package:about_me/features/profile/presentation/profile_screen.dart';
import 'package:about_me/features/wishlist/application/wishlist_queue.dart';
import 'package:about_me/features/wishlist/presentation/wishlist_screen.dart';

class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.preferences,
    required this.onResetQuiz,
  });

  final QuizPreferences preferences;
  final VoidCallback onResetQuiz;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AppShellCubit(),
      child: WithBloc<WishlistQueue, WishlistState>(
        createBloc:
            (context) => WishlistQueue(
              productRepository: context.read<ProductRepository>(),
              wishlistRepository: context.read<WishlistRepository>(),
            ),
        builder: (context, wishlistQueue, wishlistState, child) {
          return _AppShellView(
            preferences: preferences,
            onResetQuiz: onResetQuiz,
            wishlistQueue: wishlistQueue,
            wishlistState: wishlistState,
          );
        },
      ),
    );
  }
}

class _AppShellView extends StatelessWidget {
  const _AppShellView({
    required this.preferences,
    required this.onResetQuiz,
    required this.wishlistQueue,
    required this.wishlistState,
  });

  final QuizPreferences preferences;
  final VoidCallback onResetQuiz;
  final WishlistQueue wishlistQueue;
  final WishlistState wishlistState;

  void _openPdp(BuildContext context, Product product, String heroTag) {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 350),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (context, animation, secondaryAnimation) {
          return FadeTransition(
            opacity: animation,
            child: PdpScreen(
              product: product,
              isFavorite: wishlistState.isFavorite(product.id),
              onFavToggle: () => wishlistQueue.toggle(product.id),
              heroTag: heroTag,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppShellCubit, int>(
      builder: (context, currentIndex) {
        return Scaffold(
          extendBody: true,
          body: IndexedStack(
            index: currentIndex,
            children: [
              HomeFeedScreen(
                userName:
                    preferences.name.isNotEmpty ? preferences.name : 'Abdu',
                audience: preferences.audience,
                favoriteIds: wishlistState.favoriteIds,
                onProductTap:
                    (product, heroTag) => _openPdp(context, product, heroTag),
                onFavToggle: wishlistQueue.toggle,
              ),
              PlpScreen(
                favoriteIds: wishlistState.favoriteIds,
                onProductTap:
                    (product, heroTag) => _openPdp(context, product, heroTag),
                onFavToggle: wishlistQueue.toggle,
              ),
              WishlistScreen(
                products: wishlistState.products,
                onProductTap:
                    (product, heroTag) => _openPdp(context, product, heroTag),
                onFavToggle: wishlistQueue.toggle,
              ),
              ProfileScreen(preferences: preferences, onResetQuiz: onResetQuiz),
            ],
          ),
          bottomNavigationBar: GlassNavBar(
            currentIndex: currentIndex,
            favoriteCount: wishlistState.favoriteIds.length,
            onTap: context.read<AppShellCubit>().selectTab,
          ),
        );
      },
    );
  }
}
