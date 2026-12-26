import 'package:flutter/material.dart';

class ServiceCategoryModel {
  final String name;
  final String imagePath;
  final Color color;
  final String? coverImage;
  ServiceCategoryModel({
    required this.name,
    required this.imagePath,
    required this.color,
    this.coverImage,
  });
}
