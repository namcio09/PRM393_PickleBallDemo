import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../providers/app_providers.dart';
import '../../../widgets/app_image_card.dart';
import '../../../widgets/gradient_header.dart';

class HomeTab extends ConsumerWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courts = ref.watch(courtsProvider);
    final products = ref.watch(productsProvider);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const GradientHeader(title: 'Play harder with PickleZone', subtitle: 'Book courts, shop gear, and keep your game strong.'),
        const SizedBox(height: 16),
        const Text('Featured Courts', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        SizedBox(
          height: 260,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: courts.length,
            itemBuilder: (context, index) {
              final court = courts[index];
              return SizedBox(
                width: 220,
                child: AppImageCard(
                  image: court.image,
                  title: court.name,
                  price: court.pricePerHour,
                  rating: court.rating,
                  buttonText: 'Book',
                  onPressed: () {},
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        const Text('Featured Products', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        ...products.take(4).map(
          (product) => AppImageCard(
            image: product.image,
            title: product.name,
            price: product.price,
            rating: product.rating,
            buttonText: 'Buy',
            onPressed: () => ref.read(cartProvider.notifier).add(product.id),
          ),
        ),
      ],
    );
  }
}
