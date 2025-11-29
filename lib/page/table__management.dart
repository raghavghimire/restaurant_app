import 'package:flutter/material.dart';
import 'order_form.dart'; // import your MenuItem, OrderItem, TableOrderStorage

class TableDashboardPage extends StatefulWidget {
  const TableDashboardPage({super.key});

  @override
  State<TableDashboardPage> createState() => _TableDashboardPageState();
}

class _TableDashboardPageState extends State<TableDashboardPage> {
  @override
  Widget build(BuildContext context) {
    final tables = TableOrderStorage.tableOrders.keys.toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F9),
      appBar: AppBar(
        title: const Text(
          "Table Management",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurpleAccent,
        elevation: 4,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tables.length,
        itemBuilder: (context, index) {
          final table = tables[index];
          final orders = TableOrderStorage.getOrders(table);
          final guestCount = TableOrderStorage.getGuestCount(table);
          final totalCost = orders.fold(
              0.0, (sum, item) => sum + item.menuItem.price * item.quantity);

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 6,
            shadowColor: Colors.deepPurpleAccent.withOpacity(0.3),
            child: ExpansionTile(
              tilePadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.table_bar,
                          color: Colors.deepPurpleAccent, size: 28),
                      const SizedBox(width: 12),
                      Text("Table $table",
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text("$guestCount Guest(s)",
                          style: const TextStyle(
                              fontSize: 14, color: Colors.grey)),
                      Text("Rs ${totalCost.toStringAsFixed(2)}",
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  )
                ],
              ),
              children: orders.isEmpty
                  ? [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Center(
                          child: Text(
                            "No orders yet.",
                            style: TextStyle(
                                color: Colors.grey.shade600,
                                fontStyle: FontStyle.italic),
                          ),
                        ),
                      )
                    ]
                  : orders
                      .map(
                        (order) => Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 4),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.deepPurpleAccent.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(order.menuItem.name,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16)),
                                    const SizedBox(height: 4),
                                    Text(
                                        "Quantity: ${order.quantity} x Rs ${order.menuItem.price.toStringAsFixed(0)}",
                                        style: TextStyle(
                                            color: Colors.grey.shade700)),
                                  ],
                                ),
                              ),
                              Text(
                                  "Rs ${(order.menuItem.price * order.quantity).toStringAsFixed(0)}",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.deepPurpleAccent)),
                            ],
                          ),
                        ),
                      )
                      .toList(),
            ),
          );
        },
      ),
    );
  }
}
