import 'package:flutter/material.dart';
import 'package:food_app/model/order_storage.dart';
import 'package:food_app/page/order_form.dart';
import 'package:food_app/page/order_report.dart';
import 'package:food_app/page/print_preview.dart';
import 'package:food_app/page/print_token_page.dart';
import 'package:food_app/page/token_preview.dart';
import 'package:food_app/page/token_print.dart';
import 'package:food_app/page/order_report.dart' as report;
import 'package:food_app/page/token_print.dart' as print_page;

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tables = TableOrderStorage.tableOrders.keys.toList();

    // This list will store all orders globally
    List<OrderItem> globalOrderList = []; // ✅ Initialized

    final buttonData = [
      {
        'title': 'New Order',
        'icon': Icons.add_shopping_cart_rounded,
        'color': Colors.greenAccent,
        'page': OrderManagementPage(
          tableName: '',
          existingOrders: [],
          onOrderUpdate: (List<OrderItem> newOrders) {},
        ),
      },
      {
        'title': 'Order Reports',
        'icon': Icons.receipt_long_rounded,
        'color': Colors.orangeAccent,
        'page': OrderReportPage(),
      },
      {
        'title': 'Print Token',
        'icon': Icons.print_rounded,
        'color': Colors.blueAccent,
        'onTap': (BuildContext context) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PrintTokenPage(
                tableName: "General", // ✅ FIXED
                items: OrderStorage.orders,
              ),
            ),
          );
        },
      },
      {
        'title': 'Receipt Preview',
        'icon': Icons.print_rounded,
        'color': Colors.blueAccent,
        'onTap': (BuildContext context) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => print_page.TicketPreviewPage(
                tableName: "",
                items: OrderStorage.orders,
              ),
            ),
          );
        },
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F9),
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        title: const Text(
          '🧾 Orders Dashboard',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1,
          ),
          itemCount: buttonData.length,
          itemBuilder: (context, index) {
            final item = buttonData[index];
            return GestureDetector(
              onTap: () {
                if (item.containsKey('onTap')) {
                  (item['onTap'] as Function)(context);
                } else if (item.containsKey('page')) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => item['page'] as Widget),
                  );
                }
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      (item['color'] as Color).withOpacity(0.9),
                      (item['color'] as Color).withOpacity(0.6),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: (item['color'] as Color).withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item['icon'] as IconData,
                        size: 50, color: Colors.white),
                    const SizedBox(height: 12),
                    Text(
                      item['title'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Order Model
class Order {
  final String customerName;
  final String phoneNumber;
  final String address;
  final String details;
  final String paymentMethod;
  final String specialNotes;

  Order({
    required this.customerName,
    required this.phoneNumber,
    required this.address,
    required this.details,
    required this.paymentMethod,
    this.specialNotes = '',
  });

  get quantity => null;

  set quantity(quantity) {}
}

// Global in-memory list
List<Order> orders = [];
