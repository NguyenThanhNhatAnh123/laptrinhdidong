class Product {
  int id;
  String title;
  String description;
  String image;
  String category; // Sửa catagory -> category
  num price; // Dùng num để nhận cả int và double

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.category,
    required this.price,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      category: json['category'] ?? '',
      price: json['price'] ?? 0,
    );
  }
}
