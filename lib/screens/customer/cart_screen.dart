import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/app_providers.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final products = ref.watch(productsProvider);
    final total = ref.watch(cartTotalProvider);
    final user = ref.watch(currentUserProvider)!;

    final items = cart.entries.map((e) {
      final product = products.firstWhere((p) => p.id == e.key);
      return (product, e.value);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: items.map((item) {
                  final p = item.$1;
                  final qty = item.$2;
                  return Card(
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(p.image, width: 56, height: 56, fit: BoxFit.cover),
                      ),
                      title: Text(p.name),
                      subtitle: Text('${p.price.toStringAsFixed(0)}k x $qty'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(onPressed: () => ref.read(cartProvider.notifier).decrease(p.id), icon: const Icon(Icons.remove_circle_outline)),
                          Text('$qty'),
                          IconButton(onPressed: () => ref.read(cartProvider.notifier).increase(p.id), icon: const Icon(Icons.add_circle_outline)),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 8),
            Align(alignment: Alignment.centerRight, child: Text('Total: ${total.toStringAsFixed(0)}k', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: cart.isEmpty
                    ? null
                    : () {
                        ref.read(ordersProvider.notifier).createOrder(userId: user.id, cart: cart, total: total);
                        ref.read(cartProvider.notifier).clear();
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Checkout success')));
                        Navigator.pop(context);
                      },
                child: const Text('Checkout'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
