import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/app_models.dart';
import '../services/mock_data.dart';

final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

final currentUserProvider = StateProvider<AppUser?>((ref) => null);

final selectedLoginRoleProvider = StateProvider<UserRole>((ref) => UserRole.customer);

class CourtsNotifier extends Notifier<List<Court>> {
  @override
  List<Court> build() => List<Court>.from(MockData.courts);

  void addCourt(Court court) => state = [...state, court];

  void updateCourt(Court court) {
    state = [for (final item in state) if (item.id == court.id) court else item];
  }

  void deleteCourt(int id) => state = state.where((e) => e.id != id).toList();
}

final courtsProvider = NotifierProvider<CourtsNotifier, List<Court>>(CourtsNotifier.new);

class ProductsNotifier extends Notifier<List<Product>> {
  @override
  List<Product> build() => List<Product>.from(MockData.products);

  void addProduct(Product product) => state = [...state, product];

  void updateProduct(Product product) {
    state = [for (final item in state) if (item.id == product.id) product else item];
  }

  void deleteProduct(int id) => state = state.where((e) => e.id != id).toList();
}

final productsProvider = NotifierProvider<ProductsNotifier, List<Product>>(ProductsNotifier.new);

class UsersNotifier extends Notifier<List<AppUser>> {
  @override
  List<AppUser> build() => List<AppUser>.from(MockData.users);

  void updateRole(int userId, UserRole role) {
    state = [for (final u in state) if (u.id == userId) u.copyWith(role: role) else u];
    final current = ref.read(currentUserProvider);
    if (current != null && current.id == userId) {
      ref.read(currentUserProvider.notifier).state = current.copyWith(role: role);
    }
  }
}

final usersProvider = NotifierProvider<UsersNotifier, List<AppUser>>(UsersNotifier.new);

class BookingsNotifier extends Notifier<List<Booking>> {
  @override
  List<Booking> build() => List<Booking>.from(MockData.bookings);

  void createBooking({required int userId, required int courtId, required String slot, required double total}) {
    final nextId = state.isEmpty ? 1 : state.last.id + 1;
    state = [
      ...state,
      Booking(id: nextId, userId: userId, courtId: courtId, timeSlot: slot, totalPrice: total, status: BookingStatus.pending),
    ];
  }

  void updateStatus(int id, BookingStatus status) {
    state = [for (final b in state) if (b.id == id) b.copyWith(status: status) else b];
  }
}

final bookingsProvider = NotifierProvider<BookingsNotifier, List<Booking>>(BookingsNotifier.new);

class OrdersNotifier extends Notifier<List<Order>> {
  @override
  List<Order> build() => List<Order>.from(MockData.orders);

  void createOrder({required int userId, required Map<int, int> cart, required double total}) {
    final expanded = <int>[];
    for (final item in cart.entries) {
      for (var i = 0; i < item.value; i++) {
        expanded.add(item.key);
      }
    }
    final nextId = state.isEmpty ? 1 : state.last.id + 1;
    state = [...state, Order(id: nextId, userId: userId, productIds: expanded, totalPrice: total)];
  }
}

final ordersProvider = NotifierProvider<OrdersNotifier, List<Order>>(OrdersNotifier.new);

class CartNotifier extends Notifier<Map<int, int>> {
  @override
  Map<int, int> build() => {};

  void add(int productId) {
    state = {...state, productId: (state[productId] ?? 0) + 1};
  }

  void increase(int productId) => add(productId);

  void decrease(int productId) {
    final current = state[productId] ?? 0;
    if (current <= 1) {
      final copy = Map<int, int>.from(state);
      copy.remove(productId);
      state = copy;
      return;
    }
    state = {...state, productId: current - 1};
  }

  void clear() => state = {};
}

final cartProvider = NotifierProvider<CartNotifier, Map<int, int>>(CartNotifier.new);

final cartTotalProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  final products = ref.watch(productsProvider);
  final byId = {for (final p in products) p.id: p};
  return cart.entries.fold(0, (sum, e) => sum + (byId[e.key]!.price * e.value));
});

final totalRevenueProvider = Provider<double>((ref) {
  final orderRevenue = ref.watch(ordersProvider).fold(0.0, (sum, e) => sum + e.totalPrice);
  final bookingRevenue = ref.watch(bookingsProvider).fold(0.0, (sum, e) => sum + e.totalPrice);
  return orderRevenue + bookingRevenue;
});
