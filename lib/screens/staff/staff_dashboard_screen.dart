import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/app_models.dart';
import '../../providers/app_providers.dart';
import '../../widgets/gradient_header.dart';

class StaffDashboardScreen extends ConsumerWidget {
  const StaffDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookings = ref.watch(bookingsProvider);
    final todayCount = bookings.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Staff Dashboard'),
        actions: [
          IconButton(onPressed: () => ref.read(currentUserProvider.notifier).state = null, icon: const Icon(Icons.logout)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GradientHeader(title: '$todayCount bookings today', subtitle: 'Confirm or mark booking as completed.'),
          const SizedBox(height: 10),
          ...bookings.map(
            (b) => Card(
              child: ListTile(
                title: Text('Booking #${b.id} | Court ${b.courtId}'),
                subtitle: Text('${b.timeSlot} • ${b.status.name}'),
                trailing: PopupMenuButton<BookingStatus>(
                  onSelected: (value) => ref.read(bookingsProvider.notifier).updateStatus(b.id, value),
                  itemBuilder: (context) => BookingStatus.values
                      .map((e) => PopupMenuItem(value: e, child: Text(e.name)))
                      .toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
