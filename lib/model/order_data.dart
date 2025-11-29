library order_data;

class Order {
  final String customerName;
  final String details;

  Order(
      {required this.customerName,
      required this.details,
      required String phoneNumber,
      required String address,
      required String paymentMethod,
      required String specialNotes});

  get address => null;

  get phoneNumber => null;

  get paymentMethod => null;

  get specialNotes => null;
}

// Global list to store all orders
List<Order> orders = [];
