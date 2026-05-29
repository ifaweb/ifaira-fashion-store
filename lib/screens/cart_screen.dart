import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../utils/app_theme.dart';
import '../widgets/bottom_nav.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final firestoreService = context.read<FirestoreService>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Image.asset('assets/images/Logo.png', height: 36),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              await firestoreService.clearCart();
            },
          ),
        ],
      ),
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: firestoreService.getCart(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(color: AppColors.primary));
          }

          final items = snapshot.data ?? [];

          if (items.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.shopping_bag_outlined,
                      size: 60, color: AppColors.secondary),
                  SizedBox(height: 12),
                  Text('Your cart is empty', style: AppTextStyles.heading3),
                  SizedBox(height: 6),
                  Text('Add items to get started', style: AppTextStyles.bodySmall),
                ],
              ),
            );
          }

          // Calculate total
          double total = items.fold(
              0,
              (sum, item) =>
                  sum + (item['price'] ?? 0) * (item['quantity'] ?? 1));
          double delivery = 100;
          double discount = total > 5000 ? 140 : 0;
          double grandTotal = total + delivery - discount;

          return Column(
            children: [
              // Filter chips
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: Column(
                  children: [
                    const Center(
                      child: Text('My Cart', style: AppTextStyles.heading2),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),

              // Cart Items
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: items.length,
                  itemBuilder: (context, index) =>
                      _buildCartItem(items[index], firestoreService),
                ),
              ),

              // Total + Checkout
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
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total', style: AppTextStyles.heading3),
                        Text(
                          'Rs. ${grandTotal.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryDark,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pushNamed(
                          context, '/checkout',
                          arguments: {
                            'items': items,
                            'subtotal': total,
                            'delivery': delivery,
                            'discount': discount,
                            'total': grandTotal,
                          },
                        ),
                        child: const Text('Checkout', style: AppTextStyles.button),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: IfairaBottomNav(
        currentIndex: 2,
        onTap: (index) {
          if (index == 0) Navigator.pushReplacementNamed(context, '/home');
          if (index == 1) Navigator.pushReplacementNamed(context, '/categories');
          if (index == 3) Navigator.pushReplacementNamed(context, '/profile');
        },
      ),
    );
  }

  Widget _buildCartItem(
      Map<String, dynamic> item, FirestoreService firestoreService) {
    return Dismissible(
      key: Key(item['id']),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.red),
      ),
      onDismissed: (_) => firestoreService.removeFromCart(item['id']),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: _buildProductImage(item['imageUrl'] ?? ''),
            ),
            const SizedBox(width: 12),

            // Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['name'] ?? '',
                      style: AppTextStyles.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text('Rs. ${item['price']?.toString() ?? '0'}',
                      style: AppTextStyles.price),
                  if (item['size'] != null && item['size'] != '')
                    Text('Size: ${item['size']}',
                        style: AppTextStyles.bodySmall),
                ],
              ),
            ),

            // Quantity Controls
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {
                      final qty = (item['quantity'] ?? 1) - 1;
                      firestoreService.updateCartQuantity(item['id'], qty);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      child: const Icon(Icons.remove, size: 16, color: AppColors.primary),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text('${item['quantity'] ?? 1}', style: AppTextStyles.label),
                  ),
                  GestureDetector(
                    onTap: () {
                      final qty = (item['quantity'] ?? 1) + 1;
                      firestoreService.updateCartQuantity(item['id'], qty);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      child: const Icon(Icons.add, size: 16, color: AppColors.primary),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductImage(String imageUrl) {
    if (imageUrl.startsWith('assets/')) {
      return Image.asset(imageUrl, width: 80, height: 80, fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _imgPlaceholder());
    } else if (imageUrl.startsWith('http')) {
      return Image.network(imageUrl, width: 80, height: 80, fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _imgPlaceholder());
    }
    return _imgPlaceholder();
  }

  Widget _imgPlaceholder() => Container(
      width: 80, height: 80, color: AppColors.cardBg,
      child: const Icon(Icons.image_outlined, color: AppColors.secondary));
}