class Product {
  final String id;
  final String image;
  final String name;
  final Rating rating;
  final int priceCents;
  final String category;
  final String subCategory;
  final List<String> keywords;
  final String description;

  Product({
    required this.id,
    required this.image,
    required this.name,
    required this.rating,
    required this.priceCents,
    required this.category,
    required this.subCategory,
    required this.keywords,
    required this.description,
  });

  // Convert JSON to Product object
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      image: json['image'],
      name: json['name'],
      rating: Rating.fromJson(json['rating']),
      priceCents: json['priceCents'],
      category: json['category'],
      subCategory: json['subCategory'],
      keywords: List<String>.from(json['keywords']),
      description: json['description'],
    );
  }

  // Get price in dollars (divide cents by 100)
  double get priceInDollars => priceCents / 100;
}

class Rating {
  final double stars;
  final int count;

  Rating({
    required this.stars,
    required this.count,
  });

  factory Rating.fromJson(Map<String, dynamic> json) {
    return Rating(
      stars: json['stars'].toDouble(),
      count: json['count'],
    );
  }
}