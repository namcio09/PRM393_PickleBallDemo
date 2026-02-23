enum UserRole { admin, staff, customer }

enum CourtType { indoor, outdoor }

enum BookingStatus { pending, confirmed, completed }

class AppUser {
  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.role,
    required this.avatar,
  });

  final int id;
  final String name;
  final String email;
  final String password;
  final UserRole role;
  final String avatar;

  AppUser copyWith({UserRole? role}) {
    return AppUser(
      id: id,
      name: name,
      email: email,
      password: password,
      role: role ?? this.role,
      avatar: avatar,
    );
  }
}

class Court {
  const Court({
    required this.id,
    required this.name,
    required this.image,
    required this.pricePerHour,
    required this.rating,
    required this.type,
  });

  final int id;
  final String name;
  final String image;
  final double pricePerHour;
  final double rating;
  final CourtType type;

  Court copyWith({
    String? name,
    String? image,
    double? pricePerHour,
    double? rating,
    CourtType? type,
  }) {
    return Court(
      id: id,
      name: name ?? this.name,
      image: image ?? this.image,
      pricePerHour: pricePerHour ?? this.pricePerHour,
      rating: rating ?? this.rating,
      type: type ?? this.type,
    );
  }
}

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.rating,
    required this.category,
  });

  final int id;
  final String name;
  final String image;
  final double price;
  final double rating;
  final String category;

  Product copyWith({
    String? name,
    String? image,
    double? price,
    double? rating,
    String? category,
  }) {
    return Product(
      id: id,
      name: name ?? this.name,
      image: image ?? this.image,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      category: category ?? this.category,
    );
  }
}

class Booking {
  const Booking({
    required this.id,
    required this.userId,
    required this.courtId,
    required this.timeSlot,
    required this.totalPrice,
    required this.status,
  });

  final int id;
  final int userId;
  final int courtId;
  final String timeSlot;
  final double totalPrice;
  final BookingStatus status;

  Booking copyWith({BookingStatus? status}) {
    return Booking(
      id: id,
      userId: userId,
      courtId: courtId,
      timeSlot: timeSlot,
      totalPrice: totalPrice,
      status: status ?? this.status,
    );
  }
}

class Order {
  const Order({
    required this.id,
    required this.userId,
    required this.productIds,
    required this.totalPrice,
  });

  final int id;
  final int userId;
  final List<int> productIds;
  final double totalPrice;
}
