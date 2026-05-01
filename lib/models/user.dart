enum UserRole { customer, brandOwner }

class User {
  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String avatarUrl;

  // Stats
  final int ordersCount;
  final int savedCount;
  final int reviewsCount;
  final int followingCount;
  final List<String> brandNames;

  bool get hasLocalBrand => brandNames.isNotEmpty;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.avatarUrl = '',
    this.ordersCount = 0,
    this.savedCount = 0,
    this.reviewsCount = 0,
    this.followingCount = 0,
    this.brandNames = const [],
  });

  factory User.fromSupabase(dynamic sbUser) {
    final metadata = sbUser.userMetadata ?? {};
    final List<dynamic> brands = metadata['brand_names'] ?? [];
    final roleString = metadata['role'] ?? 'customer';

    UserRole role;
    if (roleString == 'brandOwner' || roleString == 'brand') {
      role = UserRole.brandOwner;
    } else {
      role = UserRole.customer;
    }

    return User(
      id: sbUser.id,
      name: metadata['full_name'] ?? 'Guest User',
      email: sbUser.email ?? '',
      role: role,
      brandNames: brands.cast<String>(),
    );
  }
}
