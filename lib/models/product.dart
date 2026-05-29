class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final String imageUrl;
  final String description;
  final double rating;
  final int reviewCount;
  final List<String> sizes;
  final List<String> colors;
  final bool isBestSeller;
  final bool isNewArrival;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    required this.description,
    this.rating = 4.5,
    this.reviewCount = 200,
    this.sizes = const ['S', 'M', 'L', 'XL', 'XXL'],
    this.colors = const [],
    this.isBestSeller = false,
    this.isNewArrival = false,
  });
}

// Sample data (replace with Firebase Firestore data in Phase 2)
final List<Product> sampleProducts = [
  Product(
    id: '1',
    name: 'Elegant Beige Abaya',
    category: 'Abayas',
    price: 3200,
    imageUrl: 'assets/images/abaya.png',
    description:
        'This elegant maxi dress is crafted from soft, breathable fabric designed for comfort and style. Its flowing silhouette and modest cut make it perfect for festive occasions, casual outings, or evening wear. Available in multiple colors, the dress features a flattering waistline and subtle detailing that adds sophistication to your look.',
    rating: 4.5,
    reviewCount: 200,
    isBestSeller: true,
    colors: ['#D4A853', '#5C3D2E', '#2E7D32', '#1565C0'],
  ),
  Product(
    id: '2',
    name: 'Maxi Long Top',
    category: 'Tops',
    price: 3200,
    imageUrl: 'assets/images/tops.png',
    description:
        'A versatile maxi long top perfect for layering or wearing alone. Made from premium fabric with elegant draping.',
    rating: 4.5,
    reviewCount: 200,
    isBestSeller: true,
    colors: ['#D4A853', '#5C3D2E', '#2E7D32', '#1565C0'],
  ),
  Product(
    id: '3',
    name: 'Floral Maxi Top',
    category: 'Tops',
    price: 2800,
    imageUrl: 'assets/images/tops.png',
    description:
        'Beautiful floral maxi top with delicate prints. Perfect for summer outings.',
    rating: 4.3,
    reviewCount: 150,
    colors: ['#F48FB1', '#FFFFFF', '#A5D6A7'],
  ),
  Product(
    id: '4',
    name: 'Stylish Sandals',
    category: 'Footwear',
    price: 1900,
    imageUrl: 'assets/images/footwear.png',
    description:
        'Comfortable and stylish sandals perfect for all occasions.',
    rating: 4.6,
    reviewCount: 320,
    isBestSeller: true,
    sizes: ['36', '37', '38', '39', '40', '41'],
    colors: ['#8B6F47', '#000000', '#FFFFFF'],
  ),
  Product(
    id: '5',
    name: 'Chic Handbag',
    category: 'Bags',
    price: 2500,
    imageUrl: 'assets/images/bag.png',
    description:
        'A chic and spacious handbag crafted from premium vegan leather.',
    rating: 4.7,
    reviewCount: 180,
    isBestSeller: true,
    sizes: ['One Size'],
    colors: ['#8B6F47', '#000000', '#D4B896'],
  ),
  Product(
    id: '6',
    name: 'Gold Necklace Set',
    category: 'Accessories',
    price: 1500,
    imageUrl: 'assets/images/accessories.png',
    description:
        'Elegant gold-plated necklace set, perfect for special occasions.',
    rating: 4.8,
    reviewCount: 95,
    sizes: ['One Size'],
    colors: ['#D4AF37'],
  ),
  Product(
    id: '7',
    name: 'Classic Hijab',
    category: 'Hijabs',
    price: 800,
    imageUrl: 'assets/images/hijab.png',
    description:
        'Soft, breathable hijab in premium chiffon material. Available in multiple colors.',
    rating: 4.9,
    reviewCount: 500,
    isBestSeller: true,
    sizes: ['One Size'],
    colors: ['#F5EFE6', '#8B6F47', '#000000', '#D4B896'],
  ),
  Product(
    id: '8',
    name: 'Sale Dress',
    category: 'Abayas',
    price: 2200,
    imageUrl: 'assets/images/new_arrivals.png',
    description:
        'Limited time sale! Elegant dress at a special discounted price.',
    rating: 4.4,
    reviewCount: 88,
    isNewArrival: true,
    colors: ['#D4A853', '#5C3D2E'],
  ),
];

final List<Map<String, dynamic>> categories = [
  {'name': 'Hijabs',       'icon': '🧕', 'image': 'assets/images/hijab.png'},
  {'name': 'Abayas',       'icon': '👗', 'image': 'assets/images/abaya.png'},
  {'name': 'Bags',         'icon': '👜', 'image': 'assets/images/bag.png'},
  {'name': 'Accessories',  'icon': '💍', 'image': 'assets/images/accessories.png'},
  {'name': 'Footwear',     'icon': '👟', 'image': 'assets/images/footwear.png'},
  {'name': 'Tops',         'icon': '👚', 'image': 'assets/images/tops.png'},
  {'name': 'New Arrivals', 'icon': '✨', 'image': 'assets/images/new_arrivals.png'},
  {'name': 'Sales',        'icon': '🏷️', 'image': 'assets/images/sales.png'},
 
];