import 'package:flutter/material.dart';

class TravelPackage {
  const TravelPackage({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.icon,
    required this.accent,
  });

  final String title;
  final String subtitle;
  final int price;
  final IconData icon;
  final Color accent;
}
