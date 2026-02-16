import 'package:flutter/foundation.dart';

class BurgerModel {
  final String name;
  final String shop;
  final double price;
  final double rating;
  final String time;
  final String image;
  final String description;
   double spicy;
  final int portion;
  final String category;
  final bool isFavorite;

  BurgerModel({
    required this.name,
    required this.shop,
    required this.price,
    required this.rating,
    required this.time,
    required this.image,
    required this.description,
    required this.spicy,
    required this.portion,
    required this.category,
    required this.isFavorite,
  });
  factory BurgerModel.fromMap(Map<String, dynamic> map){
    return BurgerModel(
      name: map['name'],
      shop: map['shop'],
      price: map['price'].toDouble(),
      rating: map['rating'].toDouble(),
      time: map['time'],
      image: map['image'],
      description: map['description'],
      spicy: map['spicy'].toDouble(),
      portion: map['portion'],
      category: map['category'],
      isFavorite: map['isFavorite'],
    );
  }
}