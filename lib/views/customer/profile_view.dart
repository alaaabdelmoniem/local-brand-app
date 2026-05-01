import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme.dart';
import '../../viewmodels/auth_viewmodel.dart';
import 'orders_view.dart'; // We'll create this next
import '../owner/owner_dashboard_view.dart';
import '../owner/register_brand_view.dart';
import 'payment_methods_view.dart';
import 'addresses_view.dart';
import '../auth/login_view.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthViewModel>().currentUser;
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(user),
              _buildStats(user),
              _buildMenu(context, user),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(dynamic user) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 40, bottom: 60, left: 24, right: 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.dark, Color(0xFF1A1A2E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppTheme.pink, width: 4),
              image: const DecorationImage(
                image: NetworkImage('https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&q=80'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(user?.name ?? 'Sara Ahmed', style: const TextStyle(fontFamily: 'Playfair Display', fontSize: 24, color: AppTheme.white)),
          const SizedBox(height: 4),
          Text(user?.email ?? 'sara.ahmed@email.com', style: const TextStyle(color: AppTheme.gray, fontSize: 13)),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildStats(dynamic user) {
    return Transform.translate(
      offset: const Offset(0, -30),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _statItem(user?.ordersCount.toString() ?? '12', 'Orders'),
            _divider(),
            _statItem(user?.savedCount.toString() ?? '5', 'Saved'),
            _divider(),
            _statItem(user?.reviewsCount.toString() ?? '3', 'Reviews'),
            _divider(),
            _statItem(user?.followingCount.toString() ?? '8', 'Following'),
          ],
        ),
      ),
    );
  }

  Widget _divider() {
    return Container(width: 1, height: 30, color: AppTheme.grayLight);
  }

  Widget _statItem(String num, String label) {
    return Column(
      children: [
        Text(num, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppTheme.dark)),
        const SizedBox(height: 3),
        Text(label, style: const TextStyle(color: AppTheme.gray, fontSize: 11)),
      ],
    );
  }

  Widget _buildMenu(BuildContext context, dynamic user) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _menuSectionTitle('My Account'),
          _menuItem(context, '📦', 'My Orders', 'Track your purchases', onTap: () {
             Navigator.push(context, MaterialPageRoute(builder: (context) => const OrdersView()));
          }),
          _menuItem(context, '🤍', 'Wishlist', 'Items you saved'),
          _menuItem(context, '📍', 'Addresses', 'Manage delivery addresses', onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const AddressesView()));
          }),
          
          const SizedBox(height: 16),
          _menuSectionTitle('My Local Brands'),
          if (user?.hasLocalBrand ?? false) ...[
            ...user!.brandNames.map((name) => _menuItem(
              context,
              '📊',
              'Dashboard',
              'Manage $name',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const OwnerDashboardView()));
              },
            )),
            _menuItem(context, '➕', 'Register Brand', 'Launch another local brand', onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterBrandView()));
            }),
          ] else
            _buildBrandSuggestion(context),

          const SizedBox(height: 16),
          _menuSectionTitle('Preferences'),
          _menuItem(context, '🔔', 'Notifications', 'Deals & updates'),
          _menuItem(context, '💳', 'Payment Methods', 'Cards & wallets', onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const PaymentMethodsView()));
          }),
          
          const SizedBox(height: 16),
          _menuSectionTitle('Account'),
          _menuItem(context, '🚪', 'Sign Out', 'See you soon!', isDanger: true, onTap: () async {
            await context.read<AuthViewModel>().signOut();
            if (context.mounted) {
              Navigator.pushAndRemoveUntil(
                context, 
                MaterialPageRoute(builder: (context) => const LoginView()),
                (route) => false,
              );
            }
          }),
        ],
      ),
    );
  }

  Widget _buildBrandSuggestion(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.pink.withOpacity(0.05), AppTheme.white],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.pink.withOpacity(0.2), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text('✨', style: TextStyle(fontSize: 20)),
              SizedBox(width: 8),
              Text('Start your own brand!', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppTheme.dark)),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Join the community of Egyptian creators and sell your global style locally.',
            style: TextStyle(color: AppTheme.gray, fontSize: 13, height: 1.4),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterBrandView()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.pink,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Register as Brand Owner', style: TextStyle(color: AppTheme.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8, top: 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(color: AppTheme.gray, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.2),
      ),
    );
  }

  Widget _menuItem(BuildContext context, String icon, String title, String subtitle, {bool isDanger = false, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2)),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: isDanger ? AppTheme.pink.withOpacity(0.1) : AppTheme.grayLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(child: Text(icon, style: const TextStyle(fontSize: 20))),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(color: isDanger ? AppTheme.pink : AppTheme.dark, fontWeight: FontWeight.w500, fontSize: 14)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: const TextStyle(color: AppTheme.gray, fontSize: 12)),
                ],
              ),
            ),
            if (!isDanger) const Icon(Icons.chevron_right, color: AppTheme.gray, size: 20),
          ],
        ),
      ),
    );
  }
}
