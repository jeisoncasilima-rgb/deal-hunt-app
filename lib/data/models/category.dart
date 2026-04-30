import 'package:flutter/material.dart';

class Category {
  final String id;
  final String name;
  final String icon;
  final Color color;

  const Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
}

class Categories {
  Categories._();

  static const List<Category> all = [
    Category(
      id: 'all',
      name: 'Todos',
      icon: 'grid_viwe',
      color: Color(0xFF6C63FF),
    ),
    Category(
      id: 'food',
      name: 'comida',
      icon: 'restaurant',
      color: Color(0xFFFF6B6B),
    ),
    Category(
      id: 'tech',
      name: 'tecnologia',
      icon: 'devices',
      color: Color(0xFF4ECDC4),
    ),
    Category(
      id: 'fashion',
      name: 'moda',
      icon: 'ckeckroom',
      color: Color(0xFFFF8ED4),
    ),
    Category(
      id: 'travel',
      name: 'viajes',
      icon: 'flight',
      color: Color(0xFF45B7D1),
    ),
    Category(
      id: 'sport',
      name: 'deportes',
      icon: 'sport_soccer',
      color: Color(0xFF96CEB4),
    ),
    Category(
      id: 'entertaiment',
      name: 'entretenimiento',
      icon: 'theaters',
      color: Color(0xFFFFBE0B),
    ),
    Category(
      id: 'health',
      name: 'salud',
      icon: 'favorite',
      color: Color(0xFF06D6A0),
    ),
  ];

  static Category findById(String id) {
    return all.firstWhere((c) => c.id == id, orElse: () => all.first);
  }
}
