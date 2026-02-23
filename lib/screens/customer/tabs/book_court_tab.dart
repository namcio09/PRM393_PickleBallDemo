import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/app_models.dart';
import '../../../providers/app_providers.dart';

class BookCourtTab extends ConsumerStatefulWidget {
  const BookCourtTab({super.key});

  @override
  ConsumerState<BookCourtTab> createState() => _BookCourtTabState();
}

class _BookCourtTabState extends ConsumerState<BookCourtTab> {
  double maxPrice = 300;
  CourtType? selectedType;
  String selectedSlot = '08:00 - 09:00';

  final slots = const [
    '08:00 - 09:00',
    '09:00 - 10:00',
    '10:00 - 11:00',
    '14:00 - 15:00',
    '15:00 - 16:00',
    '18:00 - 19:00',
  ];

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider)!;
    final courts = ref.watch(courtsProvider).where((c) {
      final typeOk = selectedType == null || c.type == selectedType;
      return c.pricePerHour <= maxPrice && typeOk;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Book Court', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Text('Max price: ${maxPrice.toStringAsFixed(0)}k'),
        Slider(value: maxPrice, min: 100, max: 300, onChanged: (v) => setState(() => maxPrice = v)),
        Wrap(
          spacing: 8,
          children: [
            FilterChip(label: const Text('All'), selected: selectedType == null, onSelected: (_) => setState(() => selectedType = null)),
            FilterChip(
              label: const Text('Indoor'),
              selected: selectedType == CourtType.indoor,
              onSelected: (_) => setState(() => selectedType = CourtType.indoor),
            ),
            FilterChip(
              label: const Text('Outdoor'),
              selected: selectedType == CourtType.outdoor,
              onSelected: (_) => setState(() => selectedType = CourtType.outdoor),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...courts.map(
          (court) => Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(court.image, height: 140, width: double.infinity, fit: BoxFit.cover),
                  ),
                  const SizedBox(height: 8),
                  Text(court.name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                  Text('${court.pricePerHour.toStringAsFixed(0)}k/hour • ${court.type.name}'),
                  const SizedBox(height: 8),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 8, childAspectRatio: 2.8),
                    itemCount: slots.length,
                    itemBuilder: (context, index) {
                      final slot = slots[index];
                      final active = selectedSlot == slot;
                      return InkWell(
                        onTap: () => setState(() => selectedSlot = slot),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: active ? Theme.of(context).colorScheme.primaryContainer : Theme.of(context).colorScheme.surfaceContainerHighest,
                          ),
                          child: Text(slot, style: const TextStyle(fontSize: 11)),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        ref.read(bookingsProvider.notifier).createBooking(
                              userId: user.id,
                              courtId: court.id,
                              slot: selectedSlot,
                              total: court.pricePerHour,
                            );
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Booking confirmed')));
                      },
                      child: const Text('Confirm Booking'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
