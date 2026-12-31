import 'dart:convert';

import 'package:flutter/widgets.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.subtitle,
    required this.price,
    required this.imageUrl,
  });
  final String id;
  final String name;
  final String categoryId;
  final String? subtitle;
  final int price;
  final String imageUrl;

  Product copyWith({
    String? id,
    String? name,
    String? categoryId,
    ValueGetter<String?>? subtitle,
    int? price,
    String? imageUrl,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      categoryId: categoryId ?? this.categoryId,
      subtitle: subtitle != null ? subtitle() : this.subtitle,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'categoryId': categoryId,
      'subtitle': subtitle,
      'price': price,
      'imageUrl': imageUrl,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      categoryId: map['categoryId'] ?? '',
      subtitle: map['subtitle'],
      price: map['price']?.toInt() ?? 0,
      imageUrl: map['imageUrl'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory Product.fromJson(String source) =>
      Product.fromMap(json.decode(source));

  @override
  String toString() {
    return 'Product(id: $id, name: $name, categoryId: $categoryId, subtitle: $subtitle, price: $price, imageUrl: $imageUrl)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Product &&
        other.id == id &&
        other.name == name &&
        other.categoryId == categoryId &&
        other.subtitle == subtitle &&
        other.price == price &&
        other.imageUrl == imageUrl;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        categoryId.hashCode ^
        subtitle.hashCode ^
        price.hashCode ^
        imageUrl.hashCode;
  }
}
