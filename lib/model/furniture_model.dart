class FurnitureModel {
  final int id;
  final String name;
  final String description;
  final int price;
  final int rating;
  final String category;
  final String type;
  final String color;
  final List<ReviewModel> reviews;

  FurnitureModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.category,
    required this.type,
    required this.color,
    required this.reviews,
  });

  factory FurnitureModel.fromJson(Map<String, dynamic> json) {
    return FurnitureModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'],
      rating: json['rating'],
      category: json['category'],
      type: json['type'],
      color: json['color'],
      reviews: (json['reviews'] as List)
          .map((i) => ReviewModel.fromJson(i))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'rating': rating,
      'category': category,
      'type': type,
      'color': color,
      'reviews': reviews.map((i) => i.toJson()).toList(),
    };
  }
}

class ReviewModel {
  final int id;
  final String username;
  final String reviewBody;
  final int rating;
  final int views;

  ReviewModel({
    required this.id,
    required this.username,
    required this.reviewBody,
    required this.rating,
    required this.views,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'],
      username: json['username'],
      reviewBody: json['review_body'],
      rating: json['rating'],
      views: json['views'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'review_body': reviewBody,
      'rating': rating,
      'views': views,
    };
  }
}
