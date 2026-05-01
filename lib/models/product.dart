class Brand {
  final String id;
  final String name;
  final String avatarText;
  final String avatarColorHex;
  final String avatarBgHex;
  final String followersCount;
  final bool isHot;

  Brand({
    required this.id,
    required this.name,
    required this.avatarText,
    required this.avatarColorHex,
    required this.avatarBgHex,
    required this.followersCount,
    this.isHot = false,
  });
}

class Product {
  final String id;
  final String name;
  final Brand brand;
  final String imageUrl;
  final double price;
  final double? oldPrice;
  final double rating;
  final int reviewsCount;
  final String badge; // e.g. "SALE", "NEW", "HOT"
  final String description;
  bool isSaved;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.imageUrl,
    required this.price,
    this.oldPrice,
    required this.rating,
    this.reviewsCount = 0,
    this.badge = '',
    this.description = '',
    this.isSaved = false,
  });
}
