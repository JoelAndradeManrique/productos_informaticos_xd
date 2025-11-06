import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final String brand;
  final double price;
  final String category;
  final String
  imagePath; // <CHANGE> Cambiar de IconData a String para la ruta de imagen

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.category,
    required this.imagePath, // <CHANGE> Ahora recibe la ruta de la imagen
  });
}
