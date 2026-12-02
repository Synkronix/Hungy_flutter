import 'package:flutter/material.dart';

class Book {
  final String id;
  final String title;
  final String author;
  final String category;
  final String synopsis;
  final Color coverColor;
  bool isAvailable;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.synopsis,
    required this.coverColor,
    this.isAvailable = true,
  });
}
