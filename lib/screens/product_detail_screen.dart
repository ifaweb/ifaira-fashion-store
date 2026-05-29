import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../utils/app_theme.dart';

class ProductDetailScreen extends StatefulWidget {
  final Map<String, dynamic> product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String? _selectedSize;
  int _quantity = 1;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    final sizes = List<String>.from(widget.product['sizes'] ?? ['S', 'M', 'L', 'XL']);
    _selectedSize = sizes.isNotEmpty ? sizes[0] : 'M';
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final sizes = List<String>.from(product['sizes'] ?? ['S', 'M', 'L', 'XL']);
    final imageUrl = product['imageUrl'] as String? ?? '';
    final rating = (product['rating'] ?? 4.5).toDouble();
    final reviewCount = product['reviewCount'] ?? 0;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Image.asset('assets/images/Logo.png', height: 36),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: AppColors.primary,
            ),
            onPressed: () => setState(() => _isFavorite = !_isFavorite),
          ),
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/cart'),
            icon: const Icon(Icons.shopping_bag_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Image
                  SizedBox(
                    height: 320,
                    width: double.infinity,
                    child: _buildImage(imageUrl),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category
                        Text(
                          (product['category'] ?? '').toString().toUpperCase(),
                          style: AppTextStyles.bodySmall,
                        ),
                        const SizedBox(height: 4),

                        // Name & Price
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                product['name'] ?? '',
                                style: AppTextStyles.heading2,
                              ),
                            ),
                            Text(
                              'Rs. ${product['price']?.toString() ?? '0'}',
                              style: AppTextStyles.price,
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // Rating
                        Row(
                          children: [
                            ...List.generate(5, (i) => Icon(
                              i < rating.floor() ? Icons.star : Icons.star_border,
                              color: const Color(0xFFF4A623),
                              size: 18,
                            )),
                            const SizedBox(width: 6),
                            Text('| $reviewCount Reviews',
                                style: AppTextStyles.bodySmall),
                          ],
                        ),

                        const SizedBox(height: 16),
                        const Divider(color: AppColors.divider),
                        const SizedBox(height: 16),

                        // Description
                        const Text('Description', style: AppTextStyles.heading3),
                        const SizedBox(height: 6),
                        Text(
                          product['description'] ?? '',
                          style: AppTextStyles.body.copyWith(
                              color: AppColors.textGrey, height: 1.6),
                        ),

                        const SizedBox(height: 20),

                        // Size selector
                        const Text('Size', style: AppTextStyles.heading3),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          children: sizes.map((size) {
                            final isSelected = _selectedSize == size;
                            return GestureDetector(
                              onTap: () => setState(() => _selectedSize = size),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primary
                                      : AppColors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: isSelected
                                        ? AppColors.primary
                                        : AppColors.border,
                                  ),
                                ),
                                child: Text(
                                  size,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: isSelected
                                        ? Colors.white
                                        : AppColors.textDark,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),

                        const SizedBox(height: 20),

                        // Quantity
                        Row(
                          children: [
                            const Text('Qty:', style: AppTextStyles.heading3),
                            const SizedBox(width: 12),
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove, size: 18),
                                    color: AppColors.primary,
                                    onPressed: () {
                                      if (_quantity > 1)
                                        setState(() => _quantity--);
                                    },
                                    constraints: const BoxConstraints(
                                        minWidth: 36, minHeight: 36),
                                    padding: EdgeInsets.zero,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12),
                                    child: Text('$_quantity',
                                        style: AppTextStyles.heading3),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.add, size: 18),
                                    color: AppColors.primary,
                                    onPressed: () =>
                                        setState(() => _quantity++),
                                    constraints: const BoxConstraints(
                                        minWidth: 36, minHeight: 36),
                                    padding: EdgeInsets.zero,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Add to Cart Button
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            decoration: BoxDecoration(
              color: AppColors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Total', style: AppTextStyles.bodySmall),
                    Text(
                      'Rs. ${((product['price'] ?? 0) * _quantity).toString()}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryDark,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () async {
                        final firestoreService =
                            context.read<FirestoreService>();
                        await firestoreService.addToCart(
                          product,
                          _quantity,
                          _selectedSize ?? 'M',
                        );
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text('Added to cart!'),
                            backgroundColor: AppColors.primary,
                            duration: const Duration(seconds: 2),
                            action: SnackBarAction(
                              label: 'View Cart',
                              textColor: Colors.white,
                              onPressed: () =>
                                  Navigator.pushNamed(context, '/cart'),
                            ),
                          ),
                        );
                      },
                      child: const Text('Add to Cart',
                          style: AppTextStyles.button),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage(String imageUrl) {
    if (imageUrl.startsWith('assets/')) {
      return Image.asset(imageUrl, fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _placeholder());
    } else if (imageUrl.startsWith('http')) {
      return Image.network(imageUrl, fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _placeholder());
    }
    return _placeholder();
  }

  Widget _placeholder() => Container(
        color: AppColors.cardBg,
        child: const Icon(Icons.image_outlined,
            color: AppColors.secondary, size: 60),
      );
}