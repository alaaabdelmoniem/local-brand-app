import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme.dart';
import '../../models/product.dart';
import '../../viewmodels/shop_viewmodel.dart';
import '../../viewmodels/cart_viewmodel.dart';
import '../../models/order.dart';

class ProductDetailView extends StatefulWidget {
  final Product product;
  const ProductDetailView({super.key, required this.product});

  @override
  State<ProductDetailView> createState() => _ProductDetailViewState();
}

class _ProductDetailViewState extends State<ProductDetailView> {
  String _selectedSize = 'S';
  Color _selectedColor = AppTheme.pinkLight;

  final List<String> sizes = ['XS', 'S', 'M', 'L', 'XL'];
  final List<Color> colors = [const Color(0xFFf8c8d4), const Color(0xFFc8d4f8), const Color(0xFFd4f8c8), const Color(0xFFf8f8c8)];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.product.brand.name.toUpperCase(), style: const TextStyle(color: AppTheme.pink, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                  const SizedBox(height: 6),
                  Text(widget.product.name, style: const TextStyle(fontFamily: 'Playfair Display', fontSize: 24, color: AppTheme.dark)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.star, color: AppTheme.gold, size: 16),
                          Icon(Icons.star, color: AppTheme.gold, size: 16),
                          Icon(Icons.star, color: AppTheme.gold, size: 16),
                          Icon(Icons.star, color: AppTheme.gold, size: 16),
                        ],
                      ),
                      const SizedBox(width: 8),
                      Text('${widget.product.rating} (128 reviews)', style: const TextStyle(color: AppTheme.gray, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('EGP ${widget.product.price.toInt()}', style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppTheme.dark)),
                      if (widget.product.oldPrice != null) ...[
                        const SizedBox(width: 10),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Text('EGP ${widget.product.oldPrice?.toInt()}', style: const TextStyle(fontSize: 16, color: AppTheme.gray, decoration: TextDecoration.lineThrough)),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          margin: const EdgeInsets.only(bottom: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                          decoration: BoxDecoration(color: AppTheme.pink.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                          child: Text('Save ${(100 - (widget.product.price / widget.product.oldPrice! * 100)).toInt()}%', style: const TextStyle(color: AppTheme.pink, fontSize: 12, fontWeight: FontWeight.bold)),
                        ),
                      ]
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text('Size', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.dark)),
                  const SizedBox(height: 10),
                  Row(
                    children: sizes.map((size) {
                      final isSelected = _selectedSize == size;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedSize = size),
                        child: Container(
                          margin: const EdgeInsets.only(right: 8),
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: isSelected ? AppTheme.pink.withOpacity(0.08) : AppTheme.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: isSelected ? AppTheme.pink : AppTheme.grayLight, width: isSelected ? 2 : 1.5),
                          ),
                          child: Center(
                            child: Text(size, style: TextStyle(color: isSelected ? AppTheme.pink : AppTheme.dark, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  const Text('Color', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.dark)),
                  const SizedBox(height: 10),
                  Row(
                    children: colors.map((color) {
                      final isSelected = _selectedColor == color;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedColor = color),
                        child: Container(
                          margin: const EdgeInsets.only(right: 10),
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: Border.all(color: isSelected ? AppTheme.pink : Colors.transparent, width: 2.5),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    widget.product.description,
                    style: const TextStyle(color: AppTheme.gray, fontSize: 13, height: 1.7),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<CartViewModel>().addToCart(OrderItem(
                                product: widget.product,
                                size: _selectedSize,
                                color: 'Selected Color',
                                quantity: 1,
                            ));
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to cart')));
                          },
                          child: const Text('Add to Cart 🛒'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 1,
                        child: TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            backgroundColor: AppTheme.offWhite,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: const Text('Buy Now', style: TextStyle(color: AppTheme.dark, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 320,
      pinned: true,
      backgroundColor: AppTheme.white,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.black.withOpacity(0.4), shape: BoxShape.circle),
          child: const Icon(Icons.arrow_back, color: AppTheme.white, size: 20),
        ),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), shape: BoxShape.circle),
            child: Icon(
              widget.product.isSaved ? Icons.favorite : Icons.favorite_border,
              color: widget.product.isSaved ? AppTheme.pink : AppTheme.dark,
              size: 20,
            ),
          ),
          onPressed: () => context.read<ShopViewModel>().toggleSaved(widget.product.id),
        ),
        const SizedBox(width: 8),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(widget.product.imageUrl, fit: BoxFit.cover),
            if (widget.product.badge.isNotEmpty)
              Positioned(
                bottom: 16,
                left: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                  decoration: BoxDecoration(
                    color: widget.product.badge == 'NEW' ? AppTheme.dark : (widget.product.badge == 'HOT' ? AppTheme.gold : AppTheme.pink),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(widget.product.badge, style: const TextStyle(color: AppTheme.white, fontSize: 11, fontWeight: FontWeight.bold)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
