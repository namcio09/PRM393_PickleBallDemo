import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../providers/app_providers.dart';

class ProfileTab extends ConsumerWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider)!;
    final bookings = ref.watch(bookingsProvider).where((b) => b.userId == user.id).toList();
    final orders = ref.watch(ordersProvider).where((o) => o.userId == user.id).toList();
    final mode = ref.watch(themeModeProvider);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(radius: 34, backgroundImage: AssetImage(user.avatar)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      Text(user.email),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SwitchListTile(
          value: mode == ThemeMode.dark,
          onChanged: (v) => ref.read(themeModeProvider.notifier).state = v ? ThemeMode.dark : ThemeMode.light,
          title: const Text('Dark mode'),
        ),
        const SizedBox(height: 4),
        Text('Booking History (${bookings.length})', style: const TextStyle(fontWeight: FontWeight.w700)),
        ...bookings.map((b) => ListTile(title: Text('Court #${b.courtId} • ${b.timeSlot}'), subtitle: Text('Status: ${b.status.name}'))),
        const Divider(),
        Text('Order History (${orders.length})', style: const TextStyle(fontWeight: FontWeight.w700)),
        ...orders.map((o) => ListTile(title: Text('Order #${o.id}'), subtitle: Text('Total: ${o.totalPrice.toStringAsFixed(0)}k'))),
        const SizedBox(height: 12),
        FilledButton.tonalIcon(
          onPressed: () => ref.read(currentUserProvider.notifier).state = null,
          icon: const Icon(Icons.logout),
          label: const Text('Logout'),
        ),
      ],
    );
  }
}
