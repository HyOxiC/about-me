library;

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:about_me/core/constants/motion.dart';
import 'package:about_me/core/theme/app_colors.dart';

class HeartButton extends StatefulWidget {
  const HeartButton({
    super.key,
    required this.isFavorite,
    required this.onToggle,
    this.size = 28,
  });

  final bool isFavorite;
  final VoidCallback onToggle;
  final double size;

  @override
  State<HeartButton> createState() => _HeartButtonState();
}

class _HeartButtonState extends State<HeartButton>
    with TickerProviderStateMixin {
  late AnimationController _scaleCtrl;
  late AnimationController _burstCtrl;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _scaleCtrl = AnimationController(vsync: this, duration: Motion.fast);
    _burstCtrl = AnimationController(vsync: this, duration: Motion.heartBurst);
    _scaleAnim = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.7), weight: 30),
      TweenSequenceItem(tween: Tween(begin: 0.7, end: 1.3), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.3, end: 1.0), weight: 30),
    ]).animate(_scaleCtrl);
  }

  @override
  void dispose() {
    _scaleCtrl.dispose();
    _burstCtrl.dispose();
    super.dispose();
  }

  void _onTap() {
    HapticFeedback.lightImpact();
    widget.onToggle();
    if (!widget.isFavorite) {
      _scaleCtrl.forward(from: 0);
      _burstCtrl.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: widget.size + 20,
        height: widget.size + 20,
        child: AnimatedBuilder(
          animation: Listenable.merge([_scaleAnim, _burstCtrl]),
          builder: (context, child) {
            return CustomPaint(
              painter: _HeartBurstPainter(
                progress: _burstCtrl.value,
                particleColor: AppColors.brand,
                size: widget.size,
              ),
              child: Center(
                child: Transform.scale(
                  scale: _scaleCtrl.isAnimating ? _scaleAnim.value : 1.0,
                  child: Icon(
                    widget.isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    size: widget.size,
                    color:
                        widget.isFavorite ? AppColors.brand : Colors.grey[400],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _HeartBurstPainter extends CustomPainter {
  _HeartBurstPainter({
    required this.progress,
    required this.particleColor,
    required this.size,
  });

  final double progress;
  final Color particleColor;
  final double size;

  @override
  void paint(Canvas canvas, Size canvasSize) {
    if (progress <= 0 || progress >= 1) return;

    final center = Offset(canvasSize.width / 2, canvasSize.height / 2);
    const particleCount = 6;
    final maxRadius = size * 1.2;

    for (int i = 0; i < particleCount; i++) {
      final angle = (2 * pi / particleCount) * i - pi / 2;
      final currentRadius = maxRadius * progress;
      final opacity = (1 - progress).clamp(0.0, 1.0);
      final particleSize = (size * 0.12) * (1 - progress * 0.5);

      final offset = Offset(
        center.dx + cos(angle) * currentRadius,
        center.dy + sin(angle) * currentRadius,
      );

      final paint =
          Paint()
            ..color = particleColor.withValues(alpha: opacity)
            ..style = PaintingStyle.fill;

      canvas.drawCircle(offset, particleSize, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _HeartBurstPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
