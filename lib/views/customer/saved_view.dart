import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme.dart';
import '../../viewmodels/shop_viewmodel.dart';
import '../widgets/product_card.dart';

class SavedView extends StatelessWidget {
  const SavedView({super.key});

  @override
  Widget build(BuildContext context) {
    final savedProducts = context.watch<ShopViewModel>().savedProducts;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: AppTheme.dark,
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {}, // For demo, assuming root navigation doesn't need back
                    child: const Text('← Back', style: TextStyle(color: AppTheme.pink, fontSize: 13)),
                  ),
                  const SizedBox(width: 16),
                  const Text('Saved Items', style: TextStyle(fontFamily: 'Playfair Display', fontSize: 24, color: AppTheme.white)),
                ],
              ),
            ),
            Expanded(
              child: savedProducts.isEmpty
                  ? const Center(child: Text('No saved items yet', style: TextStyle(color: AppTheme.gray)))
                  : GridView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: savedProducts.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.65,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemBuilder: (context, index) {
                        return ProductCard(product: savedProducts[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
