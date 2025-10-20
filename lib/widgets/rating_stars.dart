import 'package:flutter/material.dart';

class RatingStars extends StatelessWidget {
  final double rating;
  const RatingStars({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    final filled = rating.floor();
    final half = (rating - filled) >= 0.5;
    return Row(
      children: List.generate(5, (i) {
        if (i < filled) return const Icon(Icons.star, size: 14);
        if (i == filled && half) return const Icon(Icons.star_half, size: 14);
        return const Icon(Icons.star_border, size: 14);
      }),
    );
  }
}
