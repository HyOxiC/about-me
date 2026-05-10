library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:about_me/core/constants/motion.dart';
import 'package:about_me/core/models.dart';
import 'package:about_me/core/repositories/catalog_repositories.dart';
import 'package:about_me/core/theme/theme.dart';
import 'package:about_me/core/widgets/commerce_widgets.dart';
import 'package:about_me/features/style_quiz/application/style_quiz_bloc.dart';

class StyleQuizScreen extends StatelessWidget {
  const StyleQuizScreen({super.key, required this.onComplete});

  final void Function(QuizPreferences prefs) onComplete;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) => StyleQuizBloc(
            productRepository: context.read<ProductRepository>(),
          )..add(const StyleQuizOptionsRequested()),
      child: _StyleQuizView(onComplete: onComplete),
    );
  }
}

class _StyleQuizView extends StatefulWidget {
  const _StyleQuizView({required this.onComplete});

  final void Function(QuizPreferences prefs) onComplete;

  @override
  State<_StyleQuizView> createState() => _StyleQuizViewState();
}

class _StyleQuizViewState extends State<_StyleQuizView> {
  final _pageController = PageController();
  int _lastStep = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<StyleQuizBloc, StyleQuizState>(
      listenWhen:
          (previous, current) =>
              previous.step != current.step ||
              previous.completedPreferences != current.completedPreferences,
      listener: (context, state) {
        if (state.completedPreferences != null) {
          widget.onComplete(state.completedPreferences!);
          return;
        }
        if (_lastStep != state.step) {
          _lastStep = state.step;
          _pageController.animateToPage(
            state.step,
            duration: Motion.medium,
            curve: Motion.standard,
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: DecoratedBox(
            decoration: const BoxDecoration(color: AppColors.backgroundLight),
            child: SafeArea(
              child: Column(
                children: [
                  _QuizProgress(state: state),
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        _AudienceStep(state: state),
                        _StyleStep(state: state),
                        _BrandStep(state: state),
                        _SizeStep(state: state),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                    child: GradientButton(
                      label: state.step == 3 ? 'Start Shopping' : 'Continue',
                      enabled: state.canProceed,
                      onPressed:
                          () => context.read<StyleQuizBloc>().add(
                            const StyleQuizNextPressed(),
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _QuizProgress extends StatelessWidget {
  const _QuizProgress({required this.state});

  final StyleQuizState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          SizedBox.square(
            dimension: 44,
            child:
                state.step > 0
                    ? IconButton(
                      tooltip: 'Back',
                      onPressed:
                          () => context.read<StyleQuizBloc>().add(
                            const StyleQuizBackPressed(),
                          ),
                      icon: Icon(
                        Icons.arrow_back_rounded,
                        color: theme.ext.subtle,
                      ),
                    )
                    : null,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Row(
              children: List.generate(4, (index) {
                final active = index <= state.step;
                return Expanded(
                  child: AnimatedContainer(
                    duration: Motion.fast,
                    height: 3,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      gradient: active ? AppColors.brandGradient : null,
                      color: active ? null : theme.ext.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '${state.step + 1}/4',
            style: AppTypography.labelSmall.copyWith(color: theme.ext.subtle),
          ),
        ],
      ),
    );
  }
}

class _AudienceStep extends StatelessWidget {
  const _AudienceStep({required this.state});

  final StyleQuizState state;

  @override
  Widget build(BuildContext context) {
    return _QuizPage(
      title: 'Let us get personal.',
      subtitle: 'A few style signals shape the whole discovery feed.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            onChanged:
                (value) => context.read<StyleQuizBloc>().add(
                  StyleQuizNameChanged(value),
                ),
            decoration: _inputDecoration(context, 'Your name'),
            style: AppTypography.bodyLarge,
            textCapitalization: TextCapitalization.words,
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'Shopping for',
            style: AppTypography.labelLarge.copyWith(
              color: Theme.of(context).ext.subtle,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: ['Women', 'Men', 'All']
                .map((option) {
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: _ChoiceTile(
                        label: option,
                        selected: state.audience == option,
                        onTap:
                            () => context.read<StyleQuizBloc>().add(
                              StyleQuizAudienceChanged(option),
                            ),
                      ),
                    ),
                  );
                })
                .toList(growable: false),
          ),
        ],
      ),
    );
  }
}

class _StyleStep extends StatelessWidget {
  const _StyleStep({required this.state});

  final StyleQuizState state;

  @override
  Widget build(BuildContext context) {
    return _QuizPage(
      title: 'What should the feed feel like?',
      subtitle: 'Pick at least one style direction.',
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: state.styleOptions
            .map((style) {
              return _PillChoice(
                label: style,
                selected: state.styles.contains(style),
                onTap:
                    () => context.read<StyleQuizBloc>().add(
                      StyleQuizStyleToggled(style),
                    ),
              );
            })
            .toList(growable: false),
      ),
    );
  }
}

class _BrandStep extends StatelessWidget {
  const _BrandStep({required this.state});

  final StyleQuizState state;

  @override
  Widget build(BuildContext context) {
    return _QuizPage(
      title: 'Brands with signal.',
      subtitle: 'Follow brands so the feed has a point of view.',
      child: Column(
        children: state.brandOptions
            .map((brand) {
              final selected = state.brands.contains(brand);
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: _BrandChoice(
                  label: brand,
                  selected: selected,
                  onTap:
                      () => context.read<StyleQuizBloc>().add(
                        StyleQuizBrandToggled(brand),
                      ),
                ),
              );
            })
            .toList(growable: false),
      ),
    );
  }
}

class _SizeStep extends StatelessWidget {
  const _SizeStep({required this.state});

  final StyleQuizState state;
  static const _sizes = ['XS', 'S', 'M', 'L', 'XL', 'XXL'];

  @override
  Widget build(BuildContext context) {
    return _QuizPage(
      title: 'Perfect fit.',
      subtitle:
          'Size preference powers the confidence labels in product cards.',
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.8,
        ),
        itemCount: _sizes.length,
        itemBuilder: (context, index) {
          final size = _sizes[index];
          return _ChoiceTile(
            label: size,
            selected: state.preferredSize == size,
            onTap:
                () => context.read<StyleQuizBloc>().add(
                  StyleQuizSizeChanged(size),
                ),
          );
        },
      ),
    );
  }
}

class _QuizPage extends StatelessWidget {
  const _QuizPage({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(20, 38, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
                title,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.displayLarge.copyWith(
                  color: AppColors.brand,
                  fontWeight: FontWeight.w900,
                ),
              )
              .animate()
              .fadeIn(duration: Motion.medium)
              .slideY(begin: 0.08, end: 0, curve: Motion.standard),
          const SizedBox(height: AppSpacing.md),
          Text(
            subtitle,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.bodyMedium.copyWith(color: theme.ext.subtle),
          ),
          const SizedBox(height: AppSpacing.xxl),
          child,
        ],
      ),
    );
  }
}

class _ChoiceTile extends StatelessWidget {
  const _ChoiceTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Motion.fast,
        constraints: const BoxConstraints(minHeight: 58),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: selected ? AppColors.brandGradient : null,
          color: selected ? null : theme.colorScheme.surface,
          border: Border.all(
            color: selected ? Colors.transparent : theme.ext.border,
          ),
          borderRadius: AppSpacing.borderRadiusLg,
          boxShadow:
              selected
                  ? [
                    BoxShadow(
                      color: AppColors.brand.withValues(alpha: 0.18),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ]
                  : null,
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: AppTypography.titleLarge.copyWith(
            color: selected ? Colors.white : theme.ext.subtle,
          ),
        ),
      ),
    );
  }
}

class _PillChoice extends StatelessWidget {
  const _PillChoice({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final maxChipWidth = MediaQuery.sizeOf(context).width - 40;
    return GestureDetector(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxChipWidth),
        child: AnimatedContainer(
          duration: Motion.fast,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
          decoration: BoxDecoration(
            color: selected ? AppColors.brand : theme.colorScheme.surface,
            border: Border.all(
              color: selected ? AppColors.brand : theme.ext.border,
            ),
            borderRadius: AppSpacing.borderRadiusXl,
            boxShadow:
                selected
                    ? [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.14),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ]
                    : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected) ...[
                const Icon(Icons.check_rounded, color: Colors.white, size: 16),
                const SizedBox(width: 7),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.titleMedium.copyWith(
                    color:
                        selected ? Colors.white : theme.colorScheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BrandChoice extends StatelessWidget {
  const _BrandChoice({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Motion.fast,
        constraints: const BoxConstraints(minHeight: 58),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        decoration: BoxDecoration(
          color: selected ? AppColors.brand : theme.colorScheme.surface,
          border: Border.all(
            color: selected ? AppColors.brand : theme.ext.border,
          ),
          borderRadius: AppSpacing.borderRadiusLg,
          boxShadow:
              selected
                  ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.14),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ]
                  : null,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.titleLarge.copyWith(
                  color: selected ? Colors.white : theme.colorScheme.onSurface,
                ),
              ),
            ),
            const SizedBox(width: 12),
            AnimatedContainer(
              duration: Motion.fast,
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: selected ? Colors.white : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color:
                      selected
                          ? Colors.white
                          : theme.ext.subtle.withValues(alpha: 0.72),
                  width: 1.5,
                ),
              ),
              child:
                  selected
                      ? const Icon(
                        Icons.check_rounded,
                        color: Colors.black,
                        size: 16,
                      )
                      : null,
            ),
          ],
        ),
      ),
    );
  }
}

InputDecoration _inputDecoration(BuildContext context, String hint) {
  final theme = Theme.of(context);
  return InputDecoration(
    hintText: hint,
    hintStyle: AppTypography.bodyLarge.copyWith(color: theme.ext.subtle),
    filled: true,
    fillColor: theme.colorScheme.surface,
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
      borderSide: const BorderSide(color: AppColors.brand, width: 1.5),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
  );
}
