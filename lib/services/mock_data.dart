import '../models/app_models.dart';

class MockData {
  static const users = [
    AppUser(
      id: 1,
      name: 'Admin Zone',
      email: 'admin@picklezone.com',
      password: '123456',
      role: UserRole.admin,
      avatar: 'asset/images/avatar.jpg',
    ),
    AppUser(
      id: 2,
      name: 'Staff Zone',
      email: 'staff@picklezone.com',
      password: '123456',
      role: UserRole.staff,
      avatar: 'asset/images/avatar.jpg',
    ),
    AppUser(
      id: 3,
      name: 'Customer Zone',
      email: 'customer@picklezone.com',
      password: '123456',
      role: UserRole.customer,
      avatar: 'asset/images/avatar.jpg',
    ),
  ];

  static const courts = [
    Court(id: 1, name: 'Sunrise Court', image: 'asset/images/court1.jpg', pricePerHour: 180, rating: 4.8, type: CourtType.indoor),
    Court(id: 2, name: 'Storm Arena', image: 'asset/images/court2.jpg', pricePerHour: 210, rating: 4.6, type: CourtType.outdoor),
    Court(id: 3, name: 'Emerald Club', image: 'asset/images/court3.jpg', pricePerHour: 240, rating: 4.9, type: CourtType.indoor),
    Court(id: 4, name: 'Blue Spin Court', image: 'asset/images/court1.jpg', pricePerHour: 190, rating: 4.5, type: CourtType.outdoor),
    Court(id: 5, name: 'Pro Pickle Hub', image: 'asset/images/court2.jpg', pricePerHour: 260, rating: 4.9, type: CourtType.indoor),
  ];

  static const products = [
    Product(id: 1, name: 'Power Paddle X1', image: 'asset/images/product1.jpg', price: 1290, rating: 4.7, category: 'Vot'),
    Product(id: 2, name: 'Carbon Strike V2', image: 'asset/images/product2.jpg', price: 1490, rating: 4.8, category: 'Vot'),
    Product(id: 3, name: 'Outdoor Ball Pack', image: 'asset/images/product3.jpg', price: 220, rating: 4.4, category: 'Bong'),
    Product(id: 4, name: 'Indoor Ball Pro', image: 'asset/images/product4.jpg', price: 260, rating: 4.6, category: 'Bong'),
    Product(id: 5, name: 'Athlete Bag 35L', image: 'asset/images/product5.jpg', price: 790, rating: 4.5, category: 'Tui'),
    Product(id: 6, name: 'Court Grip Shoes', image: 'asset/images/product6.jpg', price: 1690, rating: 4.8, category: 'Giay'),
    Product(id: 7, name: 'Wristband Duo', image: 'asset/images/product3.jpg', price: 120, rating: 4.2, category: 'Phu kien'),
    Product(id: 8, name: 'Overgrip Comfort', image: 'asset/images/product4.jpg', price: 90, rating: 4.1, category: 'Phu kien'),
  ];

  static const bookings = [
    Booking(id: 1, userId: 3, courtId: 1, timeSlot: '09:00 - 10:00', totalPrice: 180, status: BookingStatus.pending),
    Booking(id: 2, userId: 3, courtId: 3, timeSlot: '18:00 - 19:00', totalPrice: 240, status: BookingStatus.confirmed),
  ];

  static const orders = [
    Order(id: 1, userId: 3, productIds: [1, 3], totalPrice: 1510),
  ];
}
