library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:about_me/core/constants/motion.dart';
import 'package:about_me/core/experiments/experiment_service.dart';
import 'package:about_me/core/models.dart';
import 'package:about_me/core/theme/theme.dart';
import 'package:about_me/features/profile/application/profile_cubit.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.preferences,
    required this.onResetQuiz,
  });

  final QuizPreferences preferences;
  final VoidCallback onResetQuiz;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) => ProfileCubit(
            experimentService: context.read<ExperimentService>(),
          ),
      child: _ProfileView(preferences: preferences, onResetQuiz: onResetQuiz),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView({required this.preferences, required this.onResetQuiz});

  final QuizPreferences preferences;
  final VoidCallback onResetQuiz;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 36, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _AccountWordmark(name: preferences.name),
                      const SizedBox(height: 56),
                      _AccountMenu(
                        children: [
                          const _AccountRow(
                            icon: Icons.local_shipping_outlined,
                            title: 'Your orders',
                            subtitle: 'Track shipments, returns, and invoices',
                          ),
                          _AccountRow(
                            icon: Icons.lock_outline_rounded,
                            title: 'Profile & security',
                            subtitle: 'Edit profile and login details',
                            trailing: const _PointBadge(points: 50),
                          ),
                          _AccountRow(
                            icon: Icons.straighten_rounded,
                            title: 'Your size finder',
                            subtitle:
                                'Preferred size ${preferences.preferredSize} is active',
                            trailing: const _PointBadge(points: 50),
                          ),
                          const _AccountRow(
                            icon: Icons.checkroom_outlined,
                            title: 'Virtual Try-on',
                            subtitle: 'Preview silhouettes and fit direction',
                          ),
                          _AccountRow(
                            icon: Icons.favorite_border_rounded,
                            title: 'Your favourite brands',
                            subtitle:
                                preferences.brands.isEmpty
                                    ? 'Browse through and save brands'
                                    : preferences.brands.join(', '),
                          ),
                          _AccountRow(
                            icon: Icons.auto_awesome_rounded,
                            title: 'Style profile',
                            subtitle:
                                preferences.styleTags.isEmpty
                                    ? 'Minimal discovery profile'
                                    : preferences.styleTags.join(', '),
                          ),
                          _AccountRow(
                            icon: Icons.refresh_rounded,
                            title: 'Retake style quiz',
                            subtitle: 'Rebuild your recommendations',
                            onTap: onResetQuiz,
                          ),
                        ],
                      ),
                      if (state.showDebug) ...[
                        const SizedBox(height: 18),
                        const _ExperimentDebugPanel(),
                      ],
                      const SizedBox(height: 26),
                      Center(
                        child: GestureDetector(
                          onTap: context.read<ProfileCubit>().versionTapped,
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Text(
                              'About Me v0.1.0',
                              style: AppTypography.bodySmall.copyWith(
                                color: AppColors.subtleLight,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _AccountWordmark extends StatelessWidget {
  const _AccountWordmark({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final displayName =
        name.trim().isEmpty ? 'ABDU' : name.trim().toUpperCase();
    return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _WordmarkBlock(text: 'ABOUT'),
            const SizedBox(height: 5),
            _WordmarkBlock(text: displayName),
          ],
        )
        .animate()
        .fadeIn(duration: Motion.medium)
        .slideY(begin: 0.05, end: 0, curve: Motion.standard);
  }
}

class _WordmarkBlock extends StatelessWidget {
  const _WordmarkBlock({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Container(
        color: AppColors.brand,
        padding: const EdgeInsets.fromLTRB(7, 1, 7, 3),
        child: Text(
          text,
          style: AppTypography.displayMedium.copyWith(
            color: Colors.white,
            fontSize: 31,
            height: 1,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

class _AccountMenu extends StatelessWidget {
  const _AccountMenu({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Column(
          children: [
            for (var index = 0; index < children.length; index++) ...[
              children[index],
              if (index < children.length - 1)
                const Divider(height: 1, color: AppColors.dividerLight),
            ],
          ],
        ),
      ),
    );
  }
}

class _AccountRow extends StatelessWidget {
  const _AccountRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 22),
        child: Row(
          children: [
            Icon(icon, color: AppColors.brand, size: 27),
            const SizedBox(width: 22),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.headlineSmall.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.subtleLight,
                      height: 1.25,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            trailing ?? const Icon(Icons.chevron_right_rounded, size: 24),
          ],
        ),
      ),
    );
  }
}

class _PointBadge extends StatelessWidget {
  const _PointBadge({required this.points});

  final int points;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: AppSpacing.borderRadiusXl,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.toll_rounded, color: AppColors.brand, size: 19),
          const SizedBox(width: 3),
          Text(
            '+$points',
            style: AppTypography.titleLarge.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _ExperimentDebugPanel extends StatelessWidget {
  const _ExperimentDebugPanel();

  @override
  Widget build(BuildContext context) {
    final service = context.read<ExperimentService>();
    final theme = Theme.of(context);
    return AnimatedBuilder(
      animation: service,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.warning.withValues(alpha: 0.08),
            border: Border.all(
              color: AppColors.warning.withValues(alpha: 0.28),
            ),
            borderRadius: AppSpacing.borderRadiusLg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.science_rounded,
                    color: AppColors.warning,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Experiment Debug',
                    style: AppTypography.titleMedium.copyWith(
                      color: AppColors.warning,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Assigned: ${service.assignedVariant.name}',
                style: AppTypography.bodySmall.copyWith(
                  color: theme.ext.subtle,
                ),
              ),
              Text(
                'Active: ${service.effectiveVariant.name}',
                style: AppTypography.bodySmall.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: HomeFeedExperiment.values
                    .map((variant) {
                      final active = service.effectiveVariant == variant;
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: GestureDetector(
                            onTap:
                                () => context
                                    .read<ProfileCubit>()
                                    .overrideVariant(variant),
                            child: AnimatedContainer(
                              duration: Motion.fast,
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color:
                                    active
                                        ? AppColors.warning
                                        : Colors.transparent,
                                border: Border.all(color: AppColors.warning),
                                borderRadius: AppSpacing.borderRadiusMd,
                              ),
                              child: Center(
                                child: Text(
                                  variant.name,
                                  style: AppTypography.labelSmall.copyWith(
                                    color:
                                        active
                                            ? Colors.white
                                            : AppColors.warning,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    })
                    .toList(growable: false),
              ),
              if (service.isOverridden) ...[
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: context.read<ProfileCubit>().clearExperimentOverride,
                  child: Text(
                    'Reset to assigned',
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.warning,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ).animate().fadeIn(duration: Motion.medium);
      },
    );
  }
}
