class ShopCategory {
  final String id, title, icon;
  ShopCategory({required this.id, required this.title, this.icon = ''});
  factory ShopCategory.fromJson(Map<String, dynamic> j) => ShopCategory(
    id: '${j['_id'] ?? j['id'] ?? ''}', title: '${j['title'] ?? j['name'] ?? 'Category'}', icon: '${j['icon'] ?? ''}');
}

class ShopProduct {
  final String id, title, slug, description, image, category;
  final double price, rating;
  ShopProduct({required this.id, required this.title, this.slug = '', this.description = '', this.image = '', this.category = '', this.price = 0, this.rating = 4.8});
  factory ShopProduct.fromJson(Map<String, dynamic> j) {
    final photos = j['photos'];
    final image = j['image'] ?? j['photo_url'] ?? (photos is List && photos.isNotEmpty ? photos.first : '');
    final brand = j['brand'];
    return ShopProduct(id: '${j['_id'] ?? j['id'] ?? ''}', title: '${j['title'] ?? j['name'] ?? 'Product'}', slug: '${j['slug'] ?? ''}', description: '${j['description'] ?? ''}', image: '$image', category: brand is Map ? '${brand['title'] ?? ''}' : '${j['category'] ?? ''}', price: double.tryParse('${j['current_price'] ?? j['price'] ?? 0}') ?? 0, rating: double.tryParse('${j['rating'] ?? 4.8}') ?? 4.8);
  }
}

class CartEntry {
  final ShopProduct product;
  int quantity;
  CartEntry(this.product, {this.quantity = 1});
  double get total => product.price * quantity;
}
