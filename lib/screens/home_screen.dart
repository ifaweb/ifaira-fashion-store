import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../utils/app_theme.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentBanner = 0;
  final PageController _bannerController = PageController();

  final List<Map<String, String>> banners = [
    {'title': 'Eid Collection', 'subtitle': 'Shop Now', 'image': 'assets/images/abaya.png'},
    {'title': '10% Off Sale',   'subtitle': 'Limited Time', 'image': 'assets/images/Tops.png'},
    {'title': 'New Arrivals',   'subtitle': 'Explore Now', 'image': 'assets/images/new_arrivals.png'},
  ];

  final List<Map<String, dynamic>> categories = [
    {'name': 'Hijabs',       'image': 'assets/images/Hijab.png'},
    {'name': 'Abayas',       'image': 'assets/images/abaya.png'},
    {'name': 'Bags',         'image': 'assets/images/bag.png'},
    {'name': 'Accessories',  'image': 'assets/images/accessories.png'},
    {'name': 'Footwear',     'image': 'assets/images/footwear.png'},
    {'name': 'Tops',         'image': 'assets/images/Tops.png'},
    {'name': 'New Arrivals', 'image': 'assets/images/new_arrivals.png'},
    {'name': 'Sales',        'image': 'assets/images/sales.png'},
  ];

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
            onPressed: () => Navigator.pushNamed(context, '/cart'),
            icon: const Icon(Icons.shopping_bag_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search Products...',
                  prefixIcon: const Icon(Icons.search, color: AppColors.secondary, size: 22),
                  suffixIcon: const Icon(Icons.mic_outlined, color: AppColors.secondary, size: 22),
                  filled: true,
                  fillColor: AppColors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Banner Carousel
            SizedBox(
              height: 180,
              child: PageView.builder(
                controller: _bannerController,
                onPageChanged: (i) => setState(() => _currentBanner = i),
                itemCount: banners.length,
                itemBuilder: (context, index) => _buildBanner(banners[index]),
              ),
            ),

            // Banner Dots
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                banners.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: _currentBanner == i ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentBanner == i ? AppColors.primary : AppColors.secondary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Categories
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Categories', style: AppTextStyles.heading2),
                  TextButton(
                    onPressed: () => Navigator.pushNamed(context, '/categories'),
                    child: const Text('See All',
                        style: TextStyle(color: AppColors.primary, fontSize: 13, fontFamily: 'Poppins')),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) => _buildCategoryItem(categories[index]),
              ),
            ),

            const SizedBox(height: 20),

            // Best Sellers — loaded from Firestore
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Best Sellers', style: AppTextStyles.heading2),
                  TextButton(
                    onPressed: () => Navigator.pushNamed(context, '/categories'),
                    child: const Text('See All',
                        style: TextStyle(color: AppColors.primary, fontSize: 13, fontFamily: 'Poppins')),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            StreamBuilder<List<Map<String, dynamic>>>(
              stream: firestoreService.getBestSellers(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SizedBox(
                    height: 240,
                    child: Center(
                      child: CircularProgressIndicator(color: AppColors.primary),
                    ),
                  );
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const SizedBox(
                    height: 100,
                    child: Center(child: Text('No products found', style: AppTextStyles.body)),
                  );
                }
                final products = snapshot.data!;
                return SizedBox(
                  height: 240,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: products.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: ProductCard(product: products[index]),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            // Promo Banner
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8B6F47), Color(0xFFD4B896)],
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text('10% OFF',
                                style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                    fontFamily: 'Poppins')),
                            Text('On orders above Rs. 5000',
                                style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.white70,
                                    fontFamily: 'Poppins')),
                          ],
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Icon(Icons.local_offer_outlined, color: Colors.white, size: 40),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: IfairaBottomNav(
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) Navigator.pushReplacementNamed(context, '/categories');
          if (index == 2) Navigator.pushReplacementNamed(context, '/cart');
          if (index == 3) Navigator.pushReplacementNamed(context, '/profile');
        },
      ),
    );
  }

  Widget _buildBanner(Map<String, String> banner) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: AppColors.cardBg,
        ),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(banner['image']!, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(color: AppColors.cardBg)),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    AppColors.primaryDark.withOpacity(0.7),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            Positioned(
              left: 20, top: 30,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(banner['title']!,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.w700,
                          color: Colors.white, fontFamily: 'Poppins')),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryDark,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(banner['subtitle']!,
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, fontFamily: 'Poppins')),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryItem(Map<String, dynamic> cat) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/categories'),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 60, height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: AppColors.white,
              border: Border.all(color: AppColors.border, width: 1),
            ),
            clipBehavior: Clip.hardEdge,
            child: Image.asset(cat['image'] as String, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Center(
                    child: Icon(Icons.category_outlined, color: AppColors.secondary))),
          ),
          const SizedBox(height: 5),
          Text(cat['name'] as String,
              style: const TextStyle(fontSize: 10, color: AppColors.textDark, fontFamily: 'Poppins', fontWeight: FontWeight.w500),
              textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }
}