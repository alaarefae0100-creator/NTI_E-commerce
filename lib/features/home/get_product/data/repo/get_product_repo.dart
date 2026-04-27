import 'package:ecommerce_shop/core/network/api_helper.dart';
import 'package:ecommerce_shop/core/network/api_response.dart';
import 'package:flutter/material.dart';

class Product {
  final int id;
  final String name;
  final String image;
  final double price;
  final String description;
  final double rating;
  final bool isFavorite;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    this.description = '',
    this.rating = 4.5,
    this.isFavorite = false,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      image: json['image_path'] ?? json['image'] ?? '',
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      description: json['description'] ?? '',
      rating: double.tryParse(json['rating'].toString()) ?? 4.5,
      isFavorite: json['is_favorite'] ?? false,
    );
  }
}

class GetProductsRepo {
  Future<List<Product>> getProducts() async {
    ApiResponse response = await ApiHelper().getProducts();

    if (!response.status) throw Exception(response.message);

    final List rawList = response.data['products'] ?? [];

    debugPrint('Raw products: $rawList');

    return rawList.map((json) => Product.fromJson(json)).toList();
  }
}