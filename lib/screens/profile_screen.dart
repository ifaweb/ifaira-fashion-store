import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../utils/app_theme.dart';
import '../widgets/bottom_nav.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? _userData;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final authService = context.read<AuthService>();
    final data = await authService.getUserData();
    if (mounted) {
      setState(() {
        _userData = data;
        _isLoading = false;
      });
    }
  }

  Future<void> _logout() async {
    final authService = context.read<AuthService>();
    await authService.logout();
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    final authService = context.read<AuthService>();
    final currentUser = authService.currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Image.asset('assets/images/Logo.png', height: 36),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primary))
          : SingleChildScrollView(
              child: Column(
                children: [
                  // Profile Header Card
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Text('My Profile', style: AppTextStyles.heading2),
                        const SizedBox(height: 16),

                        // Avatar
                        Stack(
                          children: [
                            Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.cardBg,
                                border: Border.all(
                                    color: AppColors.secondary, width: 2),
                              ),
                              child: const Icon(Icons.person,
                                  size: 50, color: AppColors.secondary),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.edit,
                                    size: 14, color: Colors.white),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),
                        Text(
                          _userData?['name'] ??
                              currentUser?.displayName ??
                              'User',
                          style: AppTextStyles.heading2,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _userData?['phone'] ?? '',
                          style: AppTextStyles.body,
                        ),
                        const SizedBox(height: 2),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.email_outlined,
                                size: 14, color: AppColors.textGrey),
                            const SizedBox(width: 4),
                            Text(
                              currentUser?.email ?? '',
                              style: AppTextStyles.bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Menu Items
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        _buildMenuItem(
                          context,
                          icon: Icons.shopping_bag_outlined,
                          title: 'My Orders',
                          onTap: () =>
                              Navigator.pushNamed(context, '/orders'),
                        ),
                        _buildMenuItem(
                          context,
                          icon: Icons.favorite_outline,
                          title: 'My Favorites',
                          onTap: () {},
                        ),
                        _buildMenuItem(
                          context,
                          icon: Icons.location_on_outlined,
                          title: 'Delivery Address',
                          onTap: () {},
                        ),
                        _buildMenuItem(
                          context,
                          icon: Icons.payment_outlined,
                          title: 'Payment Method',
                          onTap: () {},
                        ),
                        _buildMenuItem(
                          context,
                          icon: Icons.lock_outline,
                          title: 'Change Password',
                          onTap: () {},
                        ),
                        _buildMenuItem(
                          context,
                          icon: Icons.notifications_outlined,
                          title: 'Notification',
                          onTap: () {},
                        ),
                        _buildMenuItem(
                          context,
                          icon: Icons.help_outline,
                          title: 'Help Center',
                          onTap: () {},
                        ),
                        _buildMenuItem(
                          context,
                          icon: Icons.group_add_outlined,
                          title: 'Invite Friends',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Log Out Button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton.icon(
                        onPressed: _logout,
                        icon: const Icon(Icons.lock_outline,
                            color: AppColors.primary, size: 18),
                        label: const Text('Log Out',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1,
                              fontFamily: 'Poppins',
                            )),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.primary),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Edit Profile Button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () => _showEditProfile(context),
                        child: const Text('Edit Profile',
                            style: AppTextStyles.button),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
      bottomNavigationBar: IfairaBottomNav(
        currentIndex: 3,
        onTap: (index) {
          if (index == 0) Navigator.pushReplacementNamed(context, '/home');
          if (index == 1) Navigator.pushReplacementNamed(context, '/categories');
          if (index == 2) Navigator.pushReplacementNamed(context, '/cart');
        },
      ),
    );
  }

  void _showEditProfile(BuildContext context) {
    final nameController =
        TextEditingController(text: _userData?['name'] ?? '');
    final phoneController =
        TextEditingController(text: _userData?['phone'] ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Edit Profile', style: AppTextStyles.heading2),
            const SizedBox(height: 20),
            const Text('Name', style: AppTextStyles.heading3),
            const SizedBox(height: 8),
            TextField(controller: nameController,
                decoration: const InputDecoration(hintText: 'Your name')),
            const SizedBox(height: 16),
            const Text('Phone', style: AppTextStyles.heading3),
            const SizedBox(height: 8),
            TextField(controller: phoneController,
                decoration: const InputDecoration(hintText: 'Your phone')),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () async {
                  final authService = context.read<AuthService>();
                  await authService.updateProfile(
                      nameController.text, phoneController.text);
                  if (!mounted) return;
                  Navigator.pop(context);
                  _loadUserData();
                },
                child: const Text('Save Changes', style: AppTextStyles.button),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context,
      {required IconData icon, required String title, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 22),
            const SizedBox(width: 14),
            Expanded(child: Text(title, style: AppTextStyles.body)),
            const Icon(Icons.chevron_right, color: AppColors.textGrey, size: 20),
          ],
        ),
      ),
    );
  }
}