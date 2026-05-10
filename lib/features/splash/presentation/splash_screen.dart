library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:about_me/core/constants/motion.dart';
import 'package:about_me/core/theme/theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.onComplete});

  final VoidCallback onComplete;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future<void>.delayed(Motion.splashShowcase, () {
      if (mounted) widget.onComplete();
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _StackedWordmark(),
                SizedBox(height: 34),
                _SplashCaption(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StackedWordmark extends StatelessWidget {
  const _StackedWordmark();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
          width: 280,
          height: 90,
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              const _WordmarkPair(bottomText: 'ME!')
                  .animate()
                  .fadeIn(duration: 320.ms)
                  .slideY(begin: 0.08, end: 0, curve: Motion.standard)
                  .then(delay: 1050.ms)
                  .slideY(
                    begin: 0,
                    end: -0.12,
                    duration: 260.ms,
                    curve: Curves.easeInOutCubic,
                  )
                  .fadeOut(duration: 220.ms),
              const _WordmarkPair(bottomText: 'ABDU')
                  .animate()
                  .fadeIn(delay: 1530.ms, duration: 340.ms)
                  .slideY(
                    begin: 0.16,
                    end: 0,
                    delay: 1530.ms,
                    duration: 340.ms,
                    curve: Motion.standard,
                  ),
            ],
          ),
        )
        .animate()
        .scale(
          begin: const Offset(1, 1),
          end: const Offset(1.018, 1.018),
          delay: 1850.ms,
          duration: 240.ms,
          curve: Curves.easeOutCubic,
        )
        .then()
        .scale(
          begin: const Offset(1.018, 1.018),
          end: const Offset(1, 1),
          duration: 240.ms,
          curve: Curves.easeOutCubic,
        );
  }
}

class _WordmarkPair extends StatelessWidget {
  const _WordmarkPair({required this.bottomText});

  final String bottomText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const _WordBlock(text: 'ABOUT'),
        const SizedBox(height: 6),
        _WordBlock(text: bottomText),
      ],
    );
  }
}

class _WordBlock extends StatelessWidget {
  const _WordBlock({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Container(
        color: AppColors.brand,
        padding: const EdgeInsets.fromLTRB(8, 1, 8, 3),
        child: Text(
          text,
          maxLines: 1,
          style: AppTypography.displayLarge.copyWith(
            color: Colors.white,
            fontSize: 38,
            height: 1,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

class _SplashCaption extends StatelessWidget {
  const _SplashCaption();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
          builder: (context, constraints) {
            return SizedBox(
              width: constraints.maxWidth,
              child: Row(
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'DISCOVERY COMMERCE SHOWCASE',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.labelSmall.copyWith(
                        color: AppColors.subtleLight,
                        fontSize: 10,
                        letterSpacing: 1.9,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        )
        .animate()
        .fadeIn(delay: 700.ms, duration: 420.ms)
        .slideY(
          begin: 0.45,
          end: 0,
          delay: 700.ms,
          duration: 420.ms,
          curve: Motion.standard,
        );
  }
}
