import 'package:flutter/material.dart';
import '../models/product.dart';

class ShopViewModel extends ChangeNotifier {
  final List<Brand> _brands = [
    Brand(id: '1', name: 'Dazy', avatarText: 'DZ', avatarColorHex: 'F02D5E', avatarBgHex: 'FFE0E8', followersCount: '6M followers', isHot: true),
    Brand(id: '2', name: 'Nora', avatarText: 'NR', avatarColorHex: '3A7BD5', avatarBgHex: 'E8F0FF', followersCount: '2.1M followers'),
    Brand(id: '3', name: 'Luma', avatarText: 'LU', avatarColorHex: '27AE60', avatarBgHex: 'E8FFF0', followersCount: '890K followers'),
    Brand(id: '4', name: 'Spice', avatarText: 'SP', avatarColorHex: 'E67E22', avatarBgHex: 'FFF0E8', followersCount: '450K followers'),
  ];

  late final List<Product> _products;
  String _selectedCategory = 'All';

  ShopViewModel() {
    _products = [
      Product(
        id: 'p1',
        name: 'Lace Cotton Blouse',
        brand: _brands[0],
        imageUrl: 'https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?w=400&q=80',
        price: 190,
        oldPrice: 270,
        rating: 4.0,
        badge: '-30%',
        description: 'A beautiful lace cotton blouse, perfect for summer outings. Features breathable fabric and elegant lace patterns.',
      ),
      Product(
        id: 'p2',
        name: 'Floral Shoulder Bag',
        brand: _brands[1],
        imageUrl: 'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?w=400&q=80',
        price: 174,
        rating: 5.0,
        badge: 'NEW',
        isSaved: true,
        description: 'Stylish floral shoulder bag made with premium materials. Ideal for carrying your daily essentials with style.',
      ),
      Product(
        id: 'p3',
        name: 'Oversized Cotton Tee',
        brand: _brands[2],
        imageUrl: 'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=400&q=80',
        price: 149,
        rating: 4.2,
        badge: 'HOT',
        description: 'Comfortable oversized cotton tee. Made with 100% organic cotton for a soft feel and relaxed fit.',
      ),
      Product(
        id: 'p4',
        name: 'Wide Leg Denim Pants',
        brand: _brands[3],
        imageUrl: 'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?w=400&q=80',
        price: 418,
        oldPrice: 522,
        rating: 4.1,
        badge: '-20%',
        description: 'Trendy wide leg denim pants. Features a high waist and durable denim fabric for a classic look.',
      ),
      Product(
        id: 'p5',
        name: 'Red Sneakers',
        brand: _brands[0],
        imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400&q=80',
        price: 350,
        rating: 4.8,
        badge: 'NEW',
        description: 'Classic red sneakers with a modern twist. Lightweight and comfortable for all-day wear.',
      ),
      Product(
        id: 'p6',
        name: 'Gold Chain Necklace',
        brand: _brands[1],
        imageUrl: 'https://images.unsplash.com/photo-1617038260897-41a1f14a8ca0?w=400&q=80',
        price: 280,
        oldPrice: 330,
        rating: 4.9,
        badge: '-15%',
        description: 'Elegant gold chain necklace. A perfect accessory to add a touch of luxury to any outfit.',
      ),
    ];
  }

  List<Brand> get trendingBrands => _brands;
  List<Product> get allProducts => _products;
  List<Product> get filteredProducts => _products; // In real app, apply category filter
  String get selectedCategory => _selectedCategory;

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void toggleSaved(String productId) {
    final index = _products.indexWhere((p) => p.id == productId);
    if (index != -1) {
      _products[index].isSaved = !_products[index].isSaved;
      notifyListeners();
    }
  }

  List<Product> get savedProducts => _products.where((p) => p.isSaved).toList();
}
