import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/app_models.dart';
import '../../providers/app_providers.dart';
import '../../widgets/gradient_header.dart';

class AdminDashboardScreen extends ConsumerStatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  ConsumerState<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends ConsumerState<AdminDashboardScreen> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    final revenue = ref.watch(totalRevenueProvider);
    final bookings = ref.watch(bookingsProvider);
    final products = ref.watch(productsProvider);
    final users = ref.watch(usersProvider);
    final courts = ref.watch(courtsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(onPressed: () => ref.read(currentUserProvider.notifier).state = null, icon: const Icon(Icons.logout)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GradientHeader(
            title: 'Revenue: ${revenue.toStringAsFixed(0)}k',
            subtitle: 'Bookings: ${bookings.length} • Products: ${products.length} • Users: ${users.length}',
          ),
          const SizedBox(height: 12),
          SegmentedButton<int>(
            segments: const [
              ButtonSegment(value: 0, label: Text('Courts')),
              ButtonSegment(value: 1, label: Text('Products')),
              ButtonSegment(value: 2, label: Text('Users')),
            ],
            selected: {tab},
            onSelectionChanged: (value) => setState(() => tab = value.first),
          ),
          const SizedBox(height: 12),
          if (tab == 0) ...[
            FilledButton.tonal(
              onPressed: () {
                final nextId = courts.isEmpty ? 1 : courts.last.id + 1;
                ref.read(courtsProvider.notifier).addCourt(
                      Court(id: nextId, name: 'New Court $nextId', image: 'asset/images/court3.jpg', pricePerHour: 200, rating: 4.4, type: CourtType.indoor),
                    );
              },
              child: const Text('Add court'),
            ),
            ...courts.map(
              (c) => Card(
                child: ListTile(
                  title: Text(c.name),
                  subtitle: Text('${c.pricePerHour.toStringAsFixed(0)}k • ${c.type.name}'),
                  trailing: IconButton(
                    onPressed: () => ref.read(courtsProvider.notifier).deleteCourt(c.id),
                    icon: const Icon(Icons.delete_outline),
                  ),
                ),
              ),
            ),
          ],
          if (tab == 1) ...[
            FilledButton.tonal(
              onPressed: () {
                final nextId = products.isEmpty ? 1 : products.last.id + 1;
                ref.read(productsProvider.notifier).addProduct(
                      Product(id: nextId, name: 'New Product $nextId', image: 'asset/images/product1.jpg', price: 250, rating: 4.0, category: 'Phu kien'),
                    );
              },
              child: const Text('Add product'),
            ),
            ...products.map(
              (p) => Card(
                child: ListTile(
                  title: Text(p.name),
                  subtitle: Text('${p.price.toStringAsFixed(0)}k • ${p.category}'),
                  trailing: IconButton(
                    onPressed: () => ref.read(productsProvider.notifier).deleteProduct(p.id),
                    icon: const Icon(Icons.delete_outline),
                  ),
                ),
              ),
            ),
          ],
          if (tab == 2)
            ...users.map(
              (u) => Card(
                child: ListTile(
                  title: Text(u.name),
                  subtitle: Text(u.email),
                  trailing: DropdownButton<UserRole>(
                    value: u.role,
                    items: UserRole.values
                        .map((role) => DropdownMenuItem(value: role, child: Text(role.name)))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        ref.read(usersProvider.notifier).updateRole(u.id, value);
                      }
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
