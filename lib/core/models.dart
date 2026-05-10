library;

import 'dart:ui';
import 'package:equatable/equatable.dart';

// Product

class Product extends Equatable {
  const Product({
    required this.id,
    required this.name,
    required this.brandName,
    required this.price,
    this.originalPrice,
    required this.imageUrls,
    required this.category,
    this.sizes = const [],
    this.colors = const [],
    this.description = '',
    this.confidenceLabel,
    this.isFavorite = false,
    this.dominantColor,
  });

  final String id;
  final String name;
  final String brandName;
  final double price;
  final double? originalPrice;
  final List<String> imageUrls;
  final String category;
  final List<String> sizes;
  final List<String> colors;
  final String description;
  final ConfidenceLabel? confidenceLabel;
  final bool isFavorite;
  final Color? dominantColor;

  Product copyWith({
    String? id,
    String? name,
    String? brandName,
    double? price,
    double? originalPrice,
    List<String>? imageUrls,
    String? category,
    List<String>? sizes,
    List<String>? colors,
    String? description,
    ConfidenceLabel? confidenceLabel,
    bool? isFavorite,
    Color? dominantColor,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      brandName: brandName ?? this.brandName,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      imageUrls: imageUrls ?? this.imageUrls,
      category: category ?? this.category,
      sizes: sizes ?? this.sizes,
      colors: colors ?? this.colors,
      description: description ?? this.description,
      confidenceLabel: confidenceLabel ?? this.confidenceLabel,
      isFavorite: isFavorite ?? this.isFavorite,
      dominantColor: dominantColor ?? this.dominantColor,
    );
  }

  bool get hasDiscount => originalPrice != null && originalPrice! > price;
  int get discountPercent =>
      hasDiscount ? ((1 - price / originalPrice!) * 100).round() : 0;

  @override
  List<Object?> get props => [id, name, brandName, price, isFavorite];
}

// Confidence labels

enum ConfidenceLabel {
  popularInYourSize('Popular in your size'),
  oftenKept('Often kept (low returns)'),
  frequentlyRestocked('Frequently restocked');

  const ConfidenceLabel(this.displayText);
  final String displayText;
}

// Feed sections

sealed class FeedSection {
  const FeedSection({required this.id, required this.type});
  final String id;
  final String type;
}

class EditorialBannerSection extends FeedSection {
  const EditorialBannerSection({
    required super.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    this.ctaText = 'Explore',
    this.deepLink,
  }) : super(type: 'editorial_banner');

  final String title;
  final String subtitle;
  final String imageUrl;
  final String ctaText;
  final String? deepLink;
}

class ProductGridSection extends FeedSection {
  const ProductGridSection({
    required super.id,
    required this.title,
    required this.products,
  }) : super(type: 'product_grid');

  final String title;
  final List<Product> products;
}

class DropRowSection extends FeedSection {
  const DropRowSection({
    required super.id,
    required this.title,
    required this.drops,
  }) : super(type: 'drop_row');

  final String title;
  final List<DropItem> drops;
}

class OutfitCardSection extends FeedSection {
  const OutfitCardSection({
    required super.id,
    required this.title,
    required this.imageUrl,
    required this.hotspots,
  }) : super(type: 'outfit_card');

  final String title;
  final String imageUrl;
  final List<Hotspot> hotspots;
}

class LiveEventSection extends FeedSection {
  const LiveEventSection({
    required super.id,
    required this.title,
    required this.events,
  }) : super(type: 'live_event_strip');

  final String title;
  final List<LiveEvent> events;
}

class CreatorStripSection extends FeedSection {
  const CreatorStripSection({
    required super.id,
    required this.title,
    required this.creators,
  }) : super(type: 'creator_strip');

  final String title;
  final List<Creator> creators;
}

// Supporting models

class DropItem {
  const DropItem({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.brandName,
    required this.dropDate,
  });

  final String id;
  final String title;
  final String imageUrl;
  final String brandName;
  final DateTime dropDate;

  Duration get timeUntilDrop => dropDate.difference(DateTime.now());
  bool get isLive => DateTime.now().isAfter(dropDate);
}

class Hotspot {
  const Hotspot({
    required this.xPercent,
    required this.yPercent,
    required this.product,
  });

  final double xPercent; // 0 to 1
  final double yPercent; // 0 to 1
  final Product product;
}

class LiveEvent {
  const LiveEvent({
    required this.id,
    required this.title,
    required this.hostName,
    required this.imageUrl,
    required this.viewers,
    this.isLive = true,
  });

  final String id;
  final String title;
  final String hostName;
  final String imageUrl;
  final int viewers;
  final bool isLive;
}

class Creator {
  const Creator({
    required this.id,
    required this.name,
    required this.avatarUrl,
    this.isFollowed = false,
  });

  final String id;
  final String name;
  final String avatarUrl;
  final bool isFollowed;
}

// Style quiz

class QuizPreferences {
  const QuizPreferences({
    this.name = '',
    this.audience = 'Women',
    this.styleTags = const [],
    this.brands = const [],
    this.preferredSize = 'M',
  });

  final String name;
  final String audience;
  final List<String> styleTags;
  final List<String> brands;
  final String preferredSize;

  QuizPreferences copyWith({
    String? name,
    String? audience,
    List<String>? styleTags,
    List<String>? brands,
    String? preferredSize,
  }) {
    return QuizPreferences(
      name: name ?? this.name,
      audience: audience ?? this.audience,
      styleTags: styleTags ?? this.styleTags,
      brands: brands ?? this.brands,
      preferredSize: preferredSize ?? this.preferredSize,
    );
  }
}
