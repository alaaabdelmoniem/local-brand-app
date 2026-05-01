import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme.dart';
import '../../viewmodels/shop_viewmodel.dart';
import '../../models/product.dart';
import '../widgets/product_card.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              _buildHero(),
              _buildCategories(),
              _buildTrendingBrands(context),
              _buildFlashTimer(),
              _buildNewArrivals(context),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildHeader() {
    return Container(
      color: AppTheme.dark,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
      child: Row(
        children: [
          RichText(
            text: TextSpan(
              style: const TextStyle(fontFamily: 'Playfair Display', fontSize: 24, color: AppTheme.white),
              children: [
                const TextSpan(text: 'lo'),
                TextSpan(text: 'k', style: const TextStyle(color: AppTheme.pink)),
                const TextSpan(text: 'al'),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: AppTheme.gray, size: 18),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Search brands, styles...',
                      style: const TextStyle(color: AppTheme.gray, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          _iconBtn(Icons.notifications_none, hasBadge: true),
          const SizedBox(width: 12),
          _iconBtn(Icons.shopping_bag_outlined, hasBadge: true),
        ],
      ),
    );
  }

  Widget _iconBtn(IconData icon, {bool hasBadge = false}) {
    return Stack(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppTheme.white, size: 20),
        ),
        if (hasBadge)
          Positioned(
            top: 4,
            right: 4,
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: AppTheme.pink,
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.dark, width: 1.5),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildHero() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFF1A1A2E), Color(0xFF16213E), Color(0xFF0F3460)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: AppTheme.pink,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              '⚡ FLASH SALE · 60% OFF',
              style: TextStyle(color: AppTheme.white, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5),
            ),
          ),
          const SizedBox(height: 12),
          RichText(
            text: TextSpan(
              style: const TextStyle(fontFamily: 'Playfair Display', fontSize: 28, color: AppTheme.white, height: 1.2),
              children: [
                const TextSpan(text: 'Local brands,\n'),
                TextSpan(text: 'global style', style: const TextStyle(color: AppTheme.pink)),
              ],
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Shop directly from Egyptian creators',
            style: TextStyle(color: AppTheme.gray, fontSize: 13),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Shop now', style: TextStyle(fontSize: 14)),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    final cats = [
      {'icon': '🏠', 'label': 'All'},
      {'icon': '👗', 'label': 'Women'},
      {'icon': '👜', 'label': 'Bags'},
      {'icon': '👟', 'label': 'Shoes'},
      {'icon': '💍', 'label': 'Jewelry'},
      {'icon': '👔', 'label': 'Men'},
    ];
    return Column(
      children: [
        _secHead('Categories', 'See all'),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: cats.map((c) {
              final isActive = c['label'] == 'All';
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Column(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: isActive ? AppTheme.pink : AppTheme.grayLight,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(child: Text(c['icon']!, style: const TextStyle(fontSize: 24))),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      c['label']!,
                      style: TextStyle(
                        fontSize: 12,
                        color: isActive ? AppTheme.pink : AppTheme.gray,
                        fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _secHead(String title, String actionLabel) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontFamily: 'Playfair Display', fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.dark)),
          Text(actionLabel, style: const TextStyle(color: AppTheme.pink, fontSize: 13, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildTrendingBrands(BuildContext context) {
    final brands = context.watch<ShopViewModel>().trendingBrands;
    return Column(
      children: [
        _secHead('Trending brands', 'Follow all'),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: brands.map((b) {
              return Container(
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: AppTheme.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.grayLight, width: 1.5),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Color(int.parse('FF${b.avatarBgHex}', radix: 16)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          b.avatarText,
                          style: TextStyle(
                            color: Color(int.parse('FF${b.avatarColorHex}', radix: 16)),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(b.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        Text(b.followersCount, style: const TextStyle(color: AppTheme.gray, fontSize: 11)),
                      ],
                    ),
                    if (b.isHot) ...[
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(color: AppTheme.pink, borderRadius: BorderRadius.circular(8)),
                        child: const Text('HOT', style: TextStyle(color: AppTheme.white, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ]
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildFlashTimer() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.dark,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Text('⚡', style: TextStyle(fontSize: 22)),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Flash Sale ends in', style: TextStyle(color: AppTheme.white, fontWeight: FontWeight.bold, fontSize: 14)),
              Text('Hurry up!', style: TextStyle(color: AppTheme.gray, fontSize: 12)),
            ],
          ),
          const Spacer(),
          _digitBox('00'),
          const Padding(padding: EdgeInsets.symmetric(horizontal: 6), child: Text(':', style: TextStyle(color: AppTheme.white, fontWeight: FontWeight.bold))),
          _digitBox('40'),
          const Padding(padding: EdgeInsets.symmetric(horizontal: 6), child: Text(':', style: TextStyle(color: AppTheme.white, fontWeight: FontWeight.bold))),
          _digitBox('23'),
        ],
      ),
    );
  }

  Widget _digitBox(String digit) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: AppTheme.pink,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(digit, style: const TextStyle(color: AppTheme.white, fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    );
  }

  Widget _buildNewArrivals(BuildContext context) {
    final products = context.watch<ShopViewModel>().allProducts;
    return Column(
      children: [
        _secHead('New arrivals', 'See all'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 4, // Showing just 4 based on HTML
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.6,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              final product = products[index];
              return ProductCard(product: product);
            },
          ),
        ),
      ],
    );
  }
}
