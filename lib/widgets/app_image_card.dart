import 'package:flutter/material.dart';

class AppImageCard extends StatelessWidget {
  const AppImageCard({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.rating,
    required this.buttonText,
    required this.onPressed,
  });

  final String image;
  final String title;
  final double price;
  final double rating;
  final String buttonText;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(image, height: 120, width: double.infinity, fit: BoxFit.cover),
            ),
            const SizedBox(height: 8),
            Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${price.toStringAsFixed(0)}k'),
                Row(children: [const Icon(Icons.star, size: 16, color: Colors.amber), Text(' $rating')]),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton(onPressed: onPressed, child: Text(buttonText)),
            ),
          ],
        ),
      ),
    );
  }
}
