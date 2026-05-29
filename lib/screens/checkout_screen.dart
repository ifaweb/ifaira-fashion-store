import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../utils/app_theme.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _payment = 'cash';
  final _promoController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    // Get cart data passed from cart screen
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final items = List<Map<String, dynamic>>.from(args?['items'] ?? []);
    final subtotal = (args?['subtotal'] ?? 0).toDouble();
    final delivery = (args?['delivery'] ?? 100).toDouble();
    final discount = (args?['discount'] ?? 0).toDouble();
    final total = (args?['total'] ?? subtotal + delivery - discount).toDouble();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Image.asset('assets/images/Logo.png', height: 36),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(child: Text('Checkout', style: AppTextStyles.heading2)),
                  const SizedBox(height: 16),

                  // Deliver To
                  _buildSection(
                    title: 'Deliver To',
                    actionText: 'Edit',
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Mariya Kapildev', style: AppTextStyles.heading3),
                        SizedBox(height: 2),
                        Text('077xxxxxxxx', style: AppTextStyles.body),
                        Text('No 12, Main Street, Kandy', style: AppTextStyles.body),
                        SizedBox(height: 10),
                        Text('+ Add New Address',
                            style: TextStyle(
                                color: AppColors.primary, fontSize: 13,
                                fontWeight: FontWeight.w500, fontFamily: 'Poppins')),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Payment
                  _buildSection(
                    title: 'Payment Method',
                    child: Column(
                      children: [
                        _buildPaymentOption('cash', 'Cash on Delivery', Icons.money_outlined),
                        _buildPaymentOption('card', 'Credit / Debit Card', Icons.credit_card_outlined),
                        _buildPaymentOption('online', 'Online Payment', Icons.account_balance_outlined),
                        if (_payment == 'card') ...[
                          const SizedBox(height: 12),
                          TextField(decoration: const InputDecoration(hintText: 'Card Number')),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(child: TextField(decoration: const InputDecoration(hintText: 'Expiry Date'))),
                              const SizedBox(width: 10),
                              Expanded(child: TextField(decoration: const InputDecoration(hintText: 'CCV'))),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Order Summary
                  _buildSection(
                    title: 'Order Summary',
                    child: Column(
                      children: [
                        _buildRow('Subtotal:', 'Rs. ${subtotal.toStringAsFixed(0)}'),
                        _buildRow('Delivery Fee:', 'Rs. ${delivery.toStringAsFixed(0)}'),
                        _buildRow('Discount:', discount > 0 ? '- Rs. ${discount.toStringAsFixed(0)}' : 'Rs. 0'),
                        const Divider(color: AppColors.divider, height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Total:', style: AppTextStyles.heading3),
                            Text('Rs. ${total.toStringAsFixed(0)}',
                                style: const TextStyle(
                                    fontSize: 17, fontWeight: FontWeight.w700,
                                    color: AppColors.primaryDark, fontFamily: 'Poppins')),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Row(
                          children: [
                            Icon(Icons.local_shipping_outlined, size: 16, color: AppColors.primary),
                            SizedBox(width: 6),
                            Text('Estimated Delivery: 3-5 Days',
                                style: TextStyle(fontSize: 12, color: AppColors.primary, fontFamily: 'Poppins')),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Promo Code
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _promoController,
                          decoration: const InputDecoration(hintText: 'Enter Promo Code'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                        ),
                        child: const Text('Apply',
                            style: TextStyle(fontFamily: 'Poppins', fontSize: 14)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // Place Order Button
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            color: AppColors.white,
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _isLoading
                    ? null
                    : () => _placeOrder(context, items, total, delivery, discount),
                child: _isLoading
                    ? const SizedBox(
                        width: 22, height: 22,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                    : const Text('Place Your Order', style: AppTextStyles.button),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _placeOrder(BuildContext context, List<Map<String, dynamic>> items,
      double total, double delivery, double discount) async {
    setState(() => _isLoading = true);

    final firestoreService = context.read<FirestoreService>();

    try {
      await firestoreService.placeOrder(
        cartItems: items,
        total: total,
        deliveryFee: delivery,
        discount: discount,
        deliveryAddress: {
          'name': 'Mariya Kapildev',
          'phone': '077xxxxxxxx',
          'address': 'No 12, Main Street, Kandy',
        },
        paymentMethod: _payment,
      );

      if (!mounted) return;
      setState(() => _isLoading = false);
      _showSuccess(context);
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to place order. Try again.')),
      );
    }
  }

  Widget _buildSection({required String title, String? actionText, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.06), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: AppTextStyles.heading3),
              if (actionText != null)
                Text(actionText,
                    style: const TextStyle(fontSize: 13, color: AppColors.primary,
                        fontWeight: FontWeight.w500, fontFamily: 'Poppins')),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildPaymentOption(String value, String label, IconData icon) {
    return GestureDetector(
      onTap: () => setState(() => _payment = value),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Radio<String>(
              value: value, groupValue: _payment,
              onChanged: (v) => setState(() => _payment = v!),
              activeColor: AppColors.primary,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            Icon(icon, size: 18, color: AppColors.textGrey),
            const SizedBox(width: 6),
            Text(label, style: AppTextStyles.body),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.body),
          Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500,
              color: AppColors.textDark, fontFamily: 'Poppins')),
        ],
      ),
    );
  }

  void _showSuccess(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: AppColors.primary, size: 60),
            const SizedBox(height: 12),
            const Text('Order Placed!', style: AppTextStyles.heading2),
            const SizedBox(height: 8),
            const Text(
              'Your order has been placed successfully.\nEstimated delivery: 3-5 days.',
              textAlign: TextAlign.center,
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () =>
                    Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false),
                child: const Text('Back to Home', style: AppTextStyles.button),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }
}