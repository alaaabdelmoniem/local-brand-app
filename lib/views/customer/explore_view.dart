import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme.dart';
import '../../viewmodels/shop_viewmodel.dart';
import '../widgets/product_card.dart';

class ExploreView extends StatelessWidget {
  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    final products = context.watch<ShopViewModel>().allProducts;
    final selectedCategory = context.watch<ShopViewModel>().selectedCategory;

    final tabs = ['All', 'Women', 'Bags', 'Shoes', 'Jewelry', 'Men'];

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: AppTheme.dark,
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('All Products', style: TextStyle(fontFamily: 'Playfair Display', fontSize: 24, color: AppTheme.white)),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(16),
              child: Row(
                children: tabs.map((tab) {
                  final isActive = tab == selectedCategory;
                  return GestureDetector(
                    onTap: () => context.read<ShopViewModel>().setCategory(tab),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isActive ? AppTheme.pink : AppTheme.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: isActive ? AppTheme.pink : AppTheme.grayLight, width: 1.5),
                      ),
                      child: Text(
                        tab,
                        style: TextStyle(
                          color: isActive ? AppTheme.white : AppTheme.dark,
                          fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                itemCount: products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.6,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  return ProductCard(product: products[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}


