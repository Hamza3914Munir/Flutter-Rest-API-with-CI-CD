class Product {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double?  discountPercentage;
  final double? rating;
  final int stock;
  final List<String> tags;
  final String?  brand;
  final String? sku;
  final int weight;
  final String? warrantyInfo;
  final String? shippingInfo;
  final String? availabilityStatus;
  final List<Review> reviews;
  final String? returnPolicy;
  final int minimumOrderQuantity;
  final Map<String, dynamic> meta;
  final List<String> images;
  final String? thumbnail;

  Product({
    required this.id,
    required this.title,
    required this. description,
    required this.category,
    required this.price,
    this.discountPercentage,
    this.rating,
    required this.stock,
    required this.tags,
    this.brand,
    this.sku,
    required this.weight,
    this.warrantyInfo,
    this.shippingInfo,
    this.availabilityStatus,
    required this.reviews,
    this.returnPolicy,
    required this.minimumOrderQuantity,
    required this.meta,
    required this.images,
    this.thumbnail,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id:  json['id'],
      title:  json['title'],
      description:  json['description'],
      category:  json['category'],
      price:  (json['price'] as num).toDouble(),
      discountPercentage: json['discountPercentage']?.toDouble(),
      rating: json['rating'] != null ? (json['rating'] as num).toDouble() : null,
      stock: json['stock'],
      tags: List<String>.from(json['tags'] ?? []),
      brand: json['brand'],
      sku: json['sku'],
      weight: json['weight'],
      warrantyInfo: json['warrantyInformation'],
      shippingInfo: json['shippingInformation'],
      availabilityStatus:  json['availabilityStatus'],
      reviews: (json['reviews'] as List<dynamic>?)
          ?.map((r) => Review.fromJson(r))
          .toList() ?? [],
      returnPolicy: json['returnPolicy'],
      minimumOrderQuantity: json['minimumOrderQuantity'],
      meta:  Map<String, dynamic>.from(json['meta'] ?? {}),
      images: List<String>. from(json['images'] ?? []),
      thumbnail: json['thumbnail'],
    );
  }

  Map<String, dynamic> toJson() {
    // For favorites serialization
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'price': price,
      'discountPercentage': discountPercentage,
      'rating':  rating,
      'stock': stock,
      'tags': tags,
      'brand': brand,
      'sku': sku,
      'weight': weight,
      'warrantyInformation': warrantyInfo,
      'shippingInformation': shippingInfo,
      'availabilityStatus': availabilityStatus,
      'reviews': reviews. map((r) => r.toJson()).toList(),
      'returnPolicy': returnPolicy,
      'minimumOrderQuantity': minimumOrderQuantity,
      'meta': meta,
      'images': images,
      'thumbnail':  thumbnail,
    };
  }
}

class Review {
  final int rating;
  final String comment;
  final String reviewerName;
  final String reviewerEmail;

  Review({
    required this. rating,
    required this.comment,
    required this.reviewerName,
    required this.reviewerEmail,
  });

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    rating: json['rating'],
    comment: json['comment'],
    reviewerName: json['reviewerName'],
    reviewerEmail:  json['reviewerEmail'],
  );

  Map<String, dynamic> toJson() => {
    'rating': rating,
    'comment': comment,
    'reviewerName': reviewerName,
    'reviewerEmail': reviewerEmail,
  };
}