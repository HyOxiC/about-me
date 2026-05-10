library;

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:about_me/core/theme/app_theme.dart';

class ShimmerBox extends StatelessWidget {
  const ShimmerBox({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 12,
  });

  final double width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final ext = Theme.of(context).ext;
    return Shimmer.fromColors(
      baseColor: ext.shimmerBase,
      highlightColor: ext.shimmerHighlight,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: ext.shimmerBase,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

class ProductCardShimmer extends StatelessWidget {
  const ProductCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ShimmerBox(width: double.infinity, height: 200),
        const SizedBox(height: 8),
        ShimmerBox(width: 120, height: 14, borderRadius: 4),
        const SizedBox(height: 4),
        ShimmerBox(width: 80, height: 12, borderRadius: 4),
        const SizedBox(height: 4),
        ShimmerBox(width: 60, height: 16, borderRadius: 4),
      ],
    );
  }
}
