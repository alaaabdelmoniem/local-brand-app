import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme.dart';
import '../../viewmodels/shop_viewmodel.dart';
import '../../models/product.dart';
import '../customer/product_detail_view.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProductDetailView(product: product)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                child: Image.network(product.imageUrl, height: 160, width: double.infinity, fit: BoxFit.cover),
              ),
              if (product.badge.isNotEmpty)
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                    decoration: BoxDecoration(
                      color: product.badge == 'NEW' ? AppTheme.dark : (product.badge == 'HOT' ? AppTheme.gold : AppTheme.pink),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(product.badge, style: const TextStyle(color: AppTheme.white, fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                ),
              Positioned(
                top: 10,
                right: 10,
                child: GestureDetector(
                  onTap: () => context.read<ShopViewModel>().toggleSaved(product.id),
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(
                        product.isSaved ? Icons.favorite : Icons.favorite_border,
                        color: product.isSaved ? AppTheme.pink : AppTheme.dark,
                        size: 16,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.brand.name.toUpperCase(), style: const TextStyle(color: AppTheme.pink, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                const SizedBox(height: 2),
                Text(product.name, style: const TextStyle(color: AppTheme.dark, fontSize: 13, fontWeight: FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(product.description, style: const TextStyle(color: AppTheme.gray, fontSize: 11), maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text('EGP ${product.price.toInt()}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        if (product.oldPrice != null) ...[
                          const SizedBox(width: 4),
                          Text('${product.oldPrice?.toInt()}', style: const TextStyle(color: AppTheme.gray, fontSize: 12, decoration: TextDecoration.lineThrough)),
                        ]
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star, color: AppTheme.gold, size: 12),
                        const SizedBox(width: 2),
                        Text(product.rating.toString(), style: const TextStyle(color: AppTheme.gray, fontSize: 11)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }
}
