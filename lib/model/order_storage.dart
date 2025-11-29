import 'package:food_app/page/order_form.dart'; // adjust the import if needed

class OrderStorage {
  static final List<OrderItem> _orders = [];

  static void addOrder(List<OrderItem> newOrder) {
    _orders.addAll(newOrder);
  }

  static List<OrderItem> get orders => List.unmodifiable(_orders);

  static void clearOrders() {
    _orders.clear();
  }
}
