import 'package:cloud_firestore/cloud_firestore.dart';

class SeedData {
  static Future<void> seedProducts() async {
    final db = FirebaseFirestore.instance;

    // Check if already seeded
    final existing = await db.collection('products').limit(1).get();
    if (existing.docs.isNotEmpty) {
      print('Products already seeded!');
      return;
    }

    final products = [
      {
        'name': 'Elegant Beige Abaya',
        'category': 'Abayas',
        'price': 3200,
        'imageUrl': 'assets/images/abaya.png',
        'description': 'This elegant abaya is crafted from soft, breathable fabric designed for comfort and style.',
        'rating': 4.5,
        'reviewCount': 200,
        'isBestSeller': true,
        'isNewArrival': false,
        'sizes': ['S', 'M', 'L', 'XL', 'XXL'],
      },
      {
        'name': 'Maxi Long Top',
        'category': 'Tops',
        'price': 3200,
        'imageUrl': 'assets/images/Tops.png',
        'description': 'A versatile maxi long top perfect for layering or wearing alone.',
        'rating': 4.5,
        'reviewCount': 200,
        'isBestSeller': true,
        'isNewArrival': false,
        'sizes': ['S', 'M', 'L', 'XL', 'XXL'],
      },
      {
        'name': 'Yellow Maxi Dress',
        'category': 'Tops',
        'price': 2800,
        'imageUrl': 'assets/images/Yellow Maxi.png',
        'description': 'Beautiful floral maxi dress with delicate prints. Perfect for summer outings.',
        'rating': 4.3,
        'reviewCount': 150,
        'isBestSeller': false,
        'isNewArrival': true,
        'sizes': ['S', 'M', 'L', 'XL'],
      },
      {
        'name': 'Brown Maxi Dress',
        'category': 'Abayas',
        'price': 2600,
        'imageUrl': 'assets/images/Brown Maxi.png',
        'description': 'Elegant brown maxi dress perfect for any occasion.',
        'rating': 4.4,
        'reviewCount': 120,
        'isBestSeller': true,
        'isNewArrival': false,
        'sizes': ['S', 'M', 'L', 'XL'],
      },
      {
        'name': 'Black Maxi Dress',
        'category': 'Abayas',
        'price': 2900,
        'imageUrl': 'assets/images/Black Maxi.png',
        'description': 'Classic black maxi dress for elegant occasions.',
        'rating': 4.6,
        'reviewCount': 180,
        'isBestSeller': true,
        'isNewArrival': false,
        'sizes': ['S', 'M', 'L', 'XL', 'XXL'],
      },
      {
        'name': 'Blue Maxi Dress',
        'category': 'Abayas',
        'price': 2700,
        'imageUrl': 'assets/images/Blue Maxi.png',
        'description': 'Beautiful blue maxi dress with flowing silhouette.',
        'rating': 4.3,
        'reviewCount': 95,
        'isBestSeller': false,
        'isNewArrival': true,
        'sizes': ['S', 'M', 'L', 'XL'],
      },
      {
        'name': 'Green Maxi Dress',
        'category': 'Abayas',
        'price': 2750,
        'imageUrl': 'assets/images/Green Maxi.png',
        'description': 'Fresh green maxi dress perfect for outdoor events.',
        'rating': 4.2,
        'reviewCount': 88,
        'isBestSeller': false,
        'isNewArrival': true,
        'sizes': ['S', 'M', 'L', 'XL'],
      },
      {
        'name': 'Stylish Sandals',
        'category': 'Footwear',
        'price': 1900,
        'imageUrl': 'assets/images/sandles.png',
        'description': 'Comfortable and stylish sandals perfect for all occasions.',
        'rating': 4.6,
        'reviewCount': 320,
        'isBestSeller': true,
        'isNewArrival': false,
        'sizes': ['36', '37', '38', '39', '40', '41'],
      },
      {
        'name': 'Chic Handbag',
        'category': 'Bags',
        'price': 2500,
        'imageUrl': 'assets/images/bag.png',
        'description': 'A chic and spacious handbag crafted from premium vegan leather.',
        'rating': 4.7,
        'reviewCount': 180,
        'isBestSeller': true,
        'isNewArrival': false,
        'sizes': ['One Size'],
      },
      {
        'name': 'Modern Bag',
        'category': 'Bags',
        'price': 3100,
        'imageUrl': 'assets/images/Modern Bag.png',
        'description': 'A modern stylish bag perfect for everyday use.',
        'rating': 4.8,
        'reviewCount': 145,
        'isBestSeller': true,
        'isNewArrival': false,
        'sizes': ['One Size'],
      },
      {
        'name': 'Gold Accessories Set',
        'category': 'Accessories',
        'price': 1500,
        'imageUrl': 'assets/images/accessories.png',
        'description': 'Elegant gold accessories set, perfect for special occasions.',
        'rating': 4.8,
        'reviewCount': 95,
        'isBestSeller': false,
        'isNewArrival': true,
        'sizes': ['One Size'],
      },
      {
        'name': 'Classic Hijab',
        'category': 'Hijabs',
        'price': 800,
        'imageUrl': 'assets/images/Hijab.png',
        'description': 'Soft, breathable hijab in premium chiffon material.',
        'rating': 4.9,
        'reviewCount': 500,
        'isBestSeller': true,
        'isNewArrival': false,
        'sizes': ['One Size'],
      },
      {
        'name': 'Long Top',
        'category': 'Tops',
        'price': 1800,
        'imageUrl': 'assets/images/Long Top.png',
        'description': 'Elegant long top perfect for casual and formal wear.',
        'rating': 4.4,
        'reviewCount': 110,
        'isBestSeller': false,
        'isNewArrival': true,
        'sizes': ['S', 'M', 'L', 'XL'],
      },
      {
        'name': 'Beige Abaya',
        'category': 'Abayas',
        'price': 3500,
        'imageUrl': 'assets/images/Beige Abaya.png',
        'description': 'Premium beige abaya with intricate detailing.',
        'rating': 4.7,
        'reviewCount': 230,
        'isBestSeller': true,
        'isNewArrival': false,
        'sizes': ['S', 'M', 'L', 'XL', 'XXL'],
      },
    ];

    // Add all products to Firestore
    for (final product in products) {
      await db.collection('products').add(product);
      print('Added: ${product['name']}');
    }

    print('✅ All products seeded successfully!');
  }
}