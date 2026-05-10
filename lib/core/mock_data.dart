// Fixture data so the app runs without a backend.
library;

import 'package:about_me/core/models.dart';

abstract final class MockData {
  // Products

  static final List<Product> products = [
    const Product(
      id: 'p001',
      name: 'Oversized Linen Blazer',
      brandName: 'EDITED',
      price: 89.90,
      originalPrice: 129.90,
      imageUrls: [
        'https://images.pexels.com/photos/19317139/pexels-photo-19317139.jpeg?auto=compress&cs=tinysrgb&w=900',
        'https://images.pexels.com/photos/20712354/pexels-photo-20712354.jpeg?auto=compress&cs=tinysrgb&w=900',
      ],
      category: 'Blazers',
      sizes: ['XS', 'S', 'M', 'L', 'XL'],
      colors: ['Beige', 'Black'],
      description:
          'A relaxed-fit linen blazer with a structured shoulder. Perfect for layering over summer dresses or pairing with wide-leg trousers.',
      confidenceLabel: ConfidenceLabel.oftenKept,
    ),
    const Product(
      id: 'p002',
      name: 'High-Waist Wide Leg Jeans',
      brandName: 'Levi\'s',
      price: 79.90,
      imageUrls: [
        'https://images.pexels.com/photos/18794661/pexels-photo-18794661.jpeg?auto=compress&cs=tinysrgb&w=900',
        'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=900&auto=format&fit=crop&q=82',
      ],
      category: 'Jeans',
      sizes: ['25', '26', '27', '28', '29', '30', '32'],
      colors: ['Light Blue', 'Dark Blue'],
      description:
          'Classic wide-leg silhouette in premium denim. High-rise fit for a flattering look.',
      confidenceLabel: ConfidenceLabel.popularInYourSize,
    ),
    const Product(
      id: 'p003',
      name: 'Cashmere-Blend Knit Sweater',
      brandName: 'COS',
      price: 119.00,
      originalPrice: 159.00,
      imageUrls: [
        'https://images.pexels.com/photos/8217419/pexels-photo-8217419.jpeg?auto=compress&cs=tinysrgb&w=900',
        'https://images.pexels.com/photos/17590615/pexels-photo-17590615.jpeg?auto=compress&cs=tinysrgb&w=900',
      ],
      category: 'Knitwear',
      sizes: ['S', 'M', 'L'],
      colors: ['Cream', 'Charcoal', 'Sage'],
      description:
          'Luxuriously soft cashmere-blend knit with a relaxed dropped-shoulder design.',
    ),
    const Product(
      id: 'p004',
      name: 'Leather Platform Sneakers',
      brandName: 'Veja',
      price: 155.00,
      imageUrls: [
        'https://images.pexels.com/photos/2529148/pexels-photo-2529148.jpeg?auto=compress&cs=tinysrgb&w=900',
        'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=900&auto=format&fit=crop&q=82',
      ],
      category: 'Sneakers',
      sizes: ['36', '37', '38', '39', '40', '41', '42'],
      colors: ['White/Green', 'White/Black'],
      description:
          'Iconic platform sneaker made from ChromeFree leather with wild rubber sole.',
      confidenceLabel: ConfidenceLabel.frequentlyRestocked,
    ),
    const Product(
      id: 'p005',
      name: 'Midi Satin Slip Dress',
      brandName: 'ARKET',
      price: 69.00,
      imageUrls: [
        'https://images.pexels.com/photos/33716444/pexels-photo-33716444.jpeg?auto=compress&cs=tinysrgb&w=900',
        'https://images.pexels.com/photos/17549224/pexels-photo-17549224.jpeg?auto=compress&cs=tinysrgb&w=900',
      ],
      category: 'Dresses',
      sizes: ['XS', 'S', 'M', 'L'],
      colors: ['Champagne', 'Black', 'Sage Green'],
      description:
          'Elegant midi-length slip dress in luxurious satin. Adjustable straps and a bias cut.',
    ),
    const Product(
      id: 'p006',
      name: 'Structured Crossbody Bag',
      brandName: 'ASOS DESIGN',
      price: 42.90,
      originalPrice: 59.90,
      imageUrls: [
        'https://images.pexels.com/photos/13258257/pexels-photo-13258257.jpeg?auto=compress&cs=tinysrgb&w=900',
        'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=900&auto=format&fit=crop&q=82',
      ],
      category: 'Bags',
      sizes: ['One Size'],
      colors: ['Black', 'Tan', 'Burgundy'],
      description:
          'Compact structured crossbody with gold-tone hardware. Perfect for everyday essentials.',
      confidenceLabel: ConfidenceLabel.oftenKept,
    ),
    const Product(
      id: 'p007',
      name: 'Oversized Cotton Hoodie',
      brandName: 'Nike',
      price: 64.90,
      imageUrls: [
        'https://images.pexels.com/photos/8217419/pexels-photo-8217419.jpeg?auto=compress&cs=tinysrgb&w=900',
        'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=900&auto=format&fit=crop&q=82',
      ],
      category: 'Hoodies',
      sizes: ['XS', 'S', 'M', 'L', 'XL', 'XXL'],
      colors: ['Grey Heather', 'Black', 'Navy'],
      description: 'Brushed-fleece lined hoodie in a relaxed oversized fit.',
      confidenceLabel: ConfidenceLabel.popularInYourSize,
    ),
    const Product(
      id: 'p008',
      name: 'Tailored Cigarette Trousers',
      brandName: 'Mango',
      price: 49.90,
      imageUrls: [
        'https://images.pexels.com/photos/19317139/pexels-photo-19317139.jpeg?auto=compress&cs=tinysrgb&w=900',
        'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=900&auto=format&fit=crop&q=82',
      ],
      category: 'Trousers',
      sizes: ['34', '36', '38', '40', '42'],
      colors: ['Black', 'Navy', 'Camel'],
      description:
          'Slim-cut tailored trousers with pressed crease detail and concealed zip.',
    ),
    const Product(
      id: 'p009',
      name: 'Chunky Chain Necklace',
      brandName: 'Pilgrim',
      price: 34.90,
      originalPrice: 44.90,
      imageUrls: [
        'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=900&auto=format&fit=crop&q=82',
      ],
      category: 'Jewellery',
      sizes: ['One Size'],
      colors: ['Gold', 'Silver'],
      description:
          'Statement chain necklace in recycled metal with toggle clasp.',
      confidenceLabel: ConfidenceLabel.frequentlyRestocked,
    ),
    const Product(
      id: 'p010',
      name: 'Merino Wool Coat',
      brandName: 'COS',
      price: 250.00,
      originalPrice: 350.00,
      imageUrls: [
        'https://images.pexels.com/photos/20712354/pexels-photo-20712354.jpeg?auto=compress&cs=tinysrgb&w=900',
        'https://images.unsplash.com/photo-1539533018447-63fcce2678e3?w=900&auto=format&fit=crop&q=82',
      ],
      category: 'Coats',
      sizes: ['XS', 'S', 'M', 'L'],
      colors: ['Camel', 'Black'],
      description:
          'Double-breasted merino wool coat with notch lapels. Fully lined.',
    ),
    const Product(
      id: 'p011',
      name: 'Retro Running Sneakers',
      brandName: 'New Balance',
      price: 109.90,
      imageUrls: [
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=900&auto=format&fit=crop&q=82',
        'https://images.pexels.com/photos/4252969/pexels-photo-4252969.jpeg?auto=compress&cs=tinysrgb&w=900',
      ],
      category: 'Sneakers',
      sizes: ['37', '38', '39', '40', '41', '42', '43', '44'],
      colors: ['Grey/Navy', 'Green/Cream'],
      description:
          'Heritage-inspired 574 runner with ENCAP midsole cushioning.',
      confidenceLabel: ConfidenceLabel.popularInYourSize,
    ),
    const Product(
      id: 'p012',
      name: 'Organic Cotton T-Shirt',
      brandName: 'ARKET',
      price: 25.00,
      imageUrls: [
        'https://images.pexels.com/photos/18794661/pexels-photo-18794661.jpeg?auto=compress&cs=tinysrgb&w=900',
        'https://images.pexels.com/photos/7081113/pexels-photo-7081113.jpeg?auto=compress&cs=tinysrgb&w=900',
      ],
      category: 'T-Shirts',
      sizes: ['XS', 'S', 'M', 'L', 'XL'],
      colors: ['White', 'Black', 'Navy', 'Olive'],
      description:
          'Essential crew-neck tee in heavyweight organic cotton. Relaxed fit.',
    ),
    const Product(
      id: 'p013',
      name: 'Pleated Midi Skirt',
      brandName: 'EDITED',
      price: 59.90,
      imageUrls: [
        'https://images.pexels.com/photos/17590615/pexels-photo-17590615.jpeg?auto=compress&cs=tinysrgb&w=900',
      ],
      category: 'Skirts',
      sizes: ['XS', 'S', 'M', 'L'],
      colors: ['Black', 'Olive', 'Burgundy'],
      description:
          'Pleated midi skirt with elasticated waist. Flows beautifully on movement.',
      confidenceLabel: ConfidenceLabel.oftenKept,
    ),
    const Product(
      id: 'p014',
      name: 'Quilted Bomber Jacket',
      brandName: 'Mango',
      price: 79.90,
      originalPrice: 99.90,
      imageUrls: [
        'https://images.pexels.com/photos/19317139/pexels-photo-19317139.jpeg?auto=compress&cs=tinysrgb&w=900',
        'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=900&auto=format&fit=crop&q=82',
      ],
      category: 'Jackets',
      sizes: ['S', 'M', 'L', 'XL'],
      colors: ['Khaki', 'Black'],
      description: 'Lightweight quilted bomber with ribbed cuffs and hem.',
    ),
    const Product(
      id: 'p015',
      name: 'Leather Ankle Boots',
      brandName: 'Vagabond',
      price: 139.90,
      imageUrls: [
        'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=900&auto=format&fit=crop&q=82',
      ],
      category: 'Boots',
      sizes: ['36', '37', '38', '39', '40', '41'],
      colors: ['Black', 'Cognac'],
      description:
          'Classic Chelsea ankle boot in smooth leather with elastic side panels.',
      confidenceLabel: ConfidenceLabel.frequentlyRestocked,
    ),
    const Product(
      id: 'p016',
      name: 'Ribbed Bodycon Dress',
      brandName: 'ASOS DESIGN',
      price: 29.90,
      imageUrls: [
        'https://images.pexels.com/photos/17549224/pexels-photo-17549224.jpeg?auto=compress&cs=tinysrgb&w=900',
      ],
      category: 'Dresses',
      sizes: ['XS', 'S', 'M', 'L', 'XL'],
      colors: ['Black', 'Mocha', 'Forest Green'],
      description:
          'Figure-hugging ribbed dress with a crew neck and long sleeves.',
    ),
    const Product(
      id: 'p017',
      name: 'Canvas Tote Bag',
      brandName: 'ARKET',
      price: 35.00,
      imageUrls: [
        'https://images.pexels.com/photos/13258257/pexels-photo-13258257.jpeg?auto=compress&cs=tinysrgb&w=900',
      ],
      category: 'Bags',
      sizes: ['One Size'],
      colors: ['Natural', 'Black'],
      description:
          'Sturdy cotton canvas tote with interior pocket. Ethically made.',
      confidenceLabel: ConfidenceLabel.oftenKept,
    ),
    const Product(
      id: 'p018',
      name: 'Wool-Blend Scarf',
      brandName: 'COS',
      price: 45.00,
      imageUrls: [
        'https://images.unsplash.com/photo-1520903920243-00d872a2d1c9?w=900&auto=format&fit=crop&q=82',
      ],
      category: 'Accessories',
      sizes: ['One Size'],
      colors: ['Grey', 'Camel', 'Navy'],
      description: 'Oversized wool-blend scarf with fringed edges.',
    ),
  ];

  // Categories and filters

  static const List<String> categories = [
    'All',
    'Dresses',
    'Blazers',
    'Jeans',
    'Knitwear',
    'Sneakers',
    'Bags',
    'Coats',
    'T-Shirts',
    'Skirts',
    'Jackets',
    'Boots',
    'Accessories',
    'Hoodies',
    'Trousers',
    'Jewellery',
  ];

  static const List<String> brands = [
    'EDITED',
    'Levi\'s',
    'COS',
    'Veja',
    'ARKET',
    'ASOS DESIGN',
    'Nike',
    'Mango',
    'Pilgrim',
    'New Balance',
    'Vagabond',
  ];

  static const List<String> styleTags = [
    'Minimal',
    'Streetwear',
    'Classic',
    'Bohemian',
    'Sporty',
    'Romantic',
    'Edgy',
    'Preppy',
  ];

  // Feed sections

  static List<FeedSection> feedSections() {
    return [
      EditorialBannerSection(
        id: 'editorial_1',
        title: 'Popular brands, styled for you',
        subtitle: 'Studio-clean edits with real shopping signals',
        imageUrl:
            'https://images.pexels.com/photos/7081113/pexels-photo-7081113.jpeg?auto=compress&cs=tinysrgb&w=1200',
        ctaText: 'Explore the edit',
      ),
      ProductGridSection(
        id: 'grid_trending',
        title: 'Popular right now',
        products: products.sublist(0, 6),
      ),
      DropRowSection(
        id: 'drops_1',
        title: 'Upcoming Drops',
        drops: [
          DropItem(
            id: 'd001',
            title: 'Retro Runner Collab',
            imageUrl:
                'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&auto=format&fit=crop&q=82',
            brandName: 'New Balance x ABOUT ME',
            dropDate: DateTime.now().add(
              const Duration(hours: 47, minutes: 23),
            ),
          ),
          DropItem(
            id: 'd002',
            title: 'Summer Capsule',
            imageUrl:
                'https://images.pexels.com/photos/33716444/pexels-photo-33716444.jpeg?auto=compress&cs=tinysrgb&w=800',
            brandName: 'EDITED',
            dropDate: DateTime.now().add(const Duration(days: 3, hours: 12)),
          ),
          DropItem(
            id: 'd003',
            title: 'Denim Reimagined',
            imageUrl:
                'https://images.pexels.com/photos/18794661/pexels-photo-18794661.jpeg?auto=compress&cs=tinysrgb&w=800',
            brandName: 'Levi\'s x ABOUT ME',
            dropDate: DateTime.now().add(const Duration(days: 5)),
          ),
        ],
      ),
      OutfitCardSection(
        id: 'outfit_1',
        title: 'Shop the look',
        imageUrl:
            'https://images.pexels.com/photos/19317139/pexels-photo-19317139.jpeg?auto=compress&cs=tinysrgb&w=1000',
        hotspots: [
          Hotspot(xPercent: 0.45, yPercent: 0.2, product: products[0]),
          Hotspot(xPercent: 0.50, yPercent: 0.55, product: products[7]),
          Hotspot(xPercent: 0.40, yPercent: 0.82, product: products[3]),
        ],
      ),
      ProductGridSection(
        id: 'grid_new',
        title: 'New in for your profile',
        products: products.sublist(6, 12),
      ),
      LiveEventSection(
        id: 'live_1',
        title: 'Live Shopping',
        events: [
          const LiveEvent(
            id: 'le001',
            title: 'Summer Dresses Haul',
            hostName: 'Sarah M.',
            imageUrl:
                'https://images.pexels.com/photos/33716444/pexels-photo-33716444.jpeg?auto=compress&cs=tinysrgb&w=500',
            viewers: 1247,
          ),
          const LiveEvent(
            id: 'le002',
            title: 'Sneaker Unboxing',
            hostName: 'Max K.',
            imageUrl:
                'https://images.pexels.com/photos/2529148/pexels-photo-2529148.jpeg?auto=compress&cs=tinysrgb&w=500',
            viewers: 892,
          ),
          const LiveEvent(
            id: 'le003',
            title: 'Date Night Outfits',
            hostName: 'Lisa F.',
            imageUrl:
                'https://images.pexels.com/photos/17549224/pexels-photo-17549224.jpeg?auto=compress&cs=tinysrgb&w=500',
            viewers: 2103,
            isLive: false,
          ),
        ],
      ),
      CreatorStripSection(
        id: 'creators_1',
        title: 'Creators to Follow',
        creators: const [
          Creator(
            id: 'c001',
            name: 'Anna Style',
            avatarUrl:
                'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200',
          ),
          Creator(
            id: 'c002',
            name: 'Max Fashion',
            avatarUrl:
                'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
          ),
          Creator(
            id: 'c003',
            name: 'Sophie K.',
            avatarUrl:
                'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200',
          ),
          Creator(
            id: 'c004',
            name: 'Tom Urban',
            avatarUrl:
                'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200',
          ),
          Creator(
            id: 'c005',
            name: 'Elena M.',
            avatarUrl:
                'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200',
          ),
        ],
      ),
      EditorialBannerSection(
        id: 'editorial_2',
        title: 'Minimal capsule',
        subtitle: 'Clean layers, neutral texture, sharp product logic',
        imageUrl:
            'https://images.pexels.com/photos/20712354/pexels-photo-20712354.jpeg?auto=compress&cs=tinysrgb&w=1200',
        ctaText: 'Open capsule',
      ),
      ProductGridSection(
        id: 'grid_sale',
        title: 'Smart price drops',
        products: products.where((p) => p.hasDiscount).toList(),
      ),
    ];
  }
}
