import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get _uid => _auth.currentUser!.uid;

  // ─── PRODUCTS ─────────────────────────────────────────────

  // Get all products as stream
  Stream<List<Map<String, dynamic>>> getProducts() {
    return _db.collection('products').snapshots().map((snap) =>
        snap.docs.map((d) => {'id': d.id, ...d.data()}).toList());
  }

  // Get products by category
  Stream<List<Map<String, dynamic>>> getProductsByCategory(String category) {
    return _db
        .collection('products')
        .where('category', isEqualTo: category)
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => {'id': d.id, ...d.data()}).toList());
  }

  // Get best sellers
  Stream<List<Map<String, dynamic>>> getBestSellers() {
    return _db
        .collection('products')
        .where('isBestSeller', isEqualTo: true)
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => {'id': d.id, ...d.data()}).toList());
  }

  // ─── CART ─────────────────────────────────────────────────

  // Get cart items stream
  Stream<List<Map<String, dynamic>>> getCart() {
    return _db
        .collection('users')
        .doc(_uid)
        .collection('cart')
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => {'id': d.id, ...d.data()}).toList());
  }

  // Add to cart
  Future<void> addToCart(Map<String, dynamic> product, int quantity,
      String size) async {
    final cartRef =
        _db.collection('users').doc(_uid).collection('cart');

    // Check if already in cart
    final existing = await cartRef
        .where('productId', isEqualTo: product['id'])
        .where('size', isEqualTo: size)
        .get();

    if (existing.docs.isNotEmpty) {
      // Update quantity
      await existing.docs.first.reference.update({
        'quantity': FieldValue.increment(quantity),
      });
    } else {
      // Add new item
      await cartRef.add({
        'productId': product['id'],
        'name': product['name'],
        'price': product['price'],
        'imageUrl': product['imageUrl'],
        'category': product['category'],
        'size': size,
        'quantity': quantity,
        'addedAt': FieldValue.serverTimestamp(),
      });
    }
  }

  // Remove from cart
  Future<void> removeFromCart(String cartItemId) async {
    await _db
        .collection('users')
        .doc(_uid)
        .collection('cart')
        .doc(cartItemId)
        .delete();
  }

  // Update cart quantity
  Future<void> updateCartQuantity(String cartItemId, int quantity) async {
    if (quantity <= 0) {
      await removeFromCart(cartItemId);
    } else {
      await _db
          .collection('users')
          .doc(_uid)
          .collection('cart')
          .doc(cartItemId)
          .update({'quantity': quantity});
    }
  }

  // Clear cart
  Future<void> clearCart() async {
    final cartRef =
        _db.collection('users').doc(_uid).collection('cart');
    final snap = await cartRef.get();
    for (final doc in snap.docs) {
      await doc.reference.delete();
    }
  }

  // ─── ORDERS ───────────────────────────────────────────────

  // Place order
  Future<String> placeOrder({
    required List<Map<String, dynamic>> cartItems,
    required double total,
    required double deliveryFee,
    required double discount,
    required Map<String, dynamic> deliveryAddress,
    required String paymentMethod,
  }) async {
    final orderRef = await _db.collection('orders').add({
      'userId': _uid,
      'items': cartItems,
      'subtotal': total - deliveryFee + discount,
      'deliveryFee': deliveryFee,
      'discount': discount,
      'total': total,
      'deliveryAddress': deliveryAddress,
      'paymentMethod': paymentMethod,
      'status': 'placed',
      'createdAt': FieldValue.serverTimestamp(),
    });

    // Clear cart after order
    await clearCart();

    return orderRef.id;
  }

  // Get order history
  Stream<List<Map<String, dynamic>>> getOrders() {
    return _db
        .collection('orders')
        .where('userId', isEqualTo: _uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => {'id': d.id, ...d.data()}).toList());
  }

  // ─── SEED PRODUCTS (run once) ─────────────────────────────
  Future<void> seedProducts() async {
    final existing = await _db.collection('products').limit(1).get();
    if (existing.docs.isNotEmpty) return; // already seeded

    final products = [
      {
        'name': 'Elegant Beige Abaya',
        'category': 'Abayas',
        'price': 3200,
        'imageUrl': 'assets/images/abaya.png',
        'description':
            'This elegant maxi dress is crafted from soft, breathable fabric designed for comfort and style.',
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
        'description':
            'A versatile maxi long top perfect for layering or wearing alone.',
        'rating': 4.5,
        'reviewCount': 200,
        'isBestSeller': true,
        'isNewArrival': false,
        'sizes': ['S', 'M', 'L', 'XL', 'XXL'],
      },
      {
        'name': 'Floral Maxi Top',
        'category': 'Tops',
        'price': 2800,
        'imageUrl': 'assets/images/Yellow Maxi.png',
        'description': 'Beautiful floral maxi top with delicate prints.',
        'rating': 4.3,
        'reviewCount': 150,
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
        'name': 'Gold Necklace Set',
        'category': 'Accessories',
        'price': 1500,
        'imageUrl': 'assets/images/accessories.png',
        'description': 'Elegant gold-plated necklace set, perfect for special occasions.',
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
        'name': 'Brown Maxi Dress',
        'category': 'Abayas',
        'price': 2200,
        'imageUrl': 'assets/images/Brown Maxi.png',
        'description': 'Elegant brown maxi dress at a special price.',
        'rating': 4.4,
        'reviewCount': 88,
        'isBestSeller': false,
        'isNewArrival': true,
        'sizes': ['S', 'M', 'L', 'XL'],
      },
    ];

    for (final product in products) {
      await _db.collection('products').add(product);
    }
  }
}