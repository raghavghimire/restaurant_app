// import 'package:flutter/material.dart';

// // ===================== MODEL CLASSES =====================
// class MenuItem {
//   final int id;
//   final String name;
//   final double price;
//   final String image;

//   MenuItem({
//     required this.id,
//     required this.name,
//     required this.price,
//     required this.image,
//   });
// }

// class OrderItem {
//   final MenuItem menuItem;
//   int quantity;

//   OrderItem({required this.menuItem, this.quantity = 1});
// }

// // ===================== TABLE STORAGE =====================
// class TableOrderStorage {
//   static final Map<String, List<OrderItem>> tableOrders = {
//     "V1": [],
//     "V2": [],
//     "V3": [],
//     "V4": [],
//     "A1": [],
//     "A2": [],
//     "A3": [],
//     "A4": [],
//     "T1": [],
//     "T2": [],
//     "T3": [],
//   };

//   static void assignOrderToTable(String table, List<OrderItem> items) {
//     tableOrders[table] = List.from(items);
//   }

//   static List<OrderItem> getOrders(String table) {
//     return tableOrders[table] ?? [];
//   }

//   static void clearTable(String table) {
//     tableOrders[table] = [];
//   }
// }

// // ===================== ORDER MANAGEMENT PAGE =====================
// class OrderManagementPage extends StatefulWidget {
//   const OrderManagementPage({super.key});

//   @override
//   State<OrderManagementPage> createState() => _OrderManagementPageState();
// }

// class _OrderManagementPageState extends State<OrderManagementPage> {
//   List<OrderItem> currentOrder = [];
//   String? selectedTable;

//   void addToOrder(MenuItem item, int quantity) {
//     final index = currentOrder.indexWhere((o) => o.menuItem.id == item.id);
//     setState(() {
//       if (index >= 0) {
//         currentOrder[index].quantity += quantity;
//       } else {
//         currentOrder.add(OrderItem(menuItem: item, quantity: quantity));
//       }
//     });
//   }

//   Future<void> assignTable() async {
//     if (selectedTable == null || currentOrder.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Select table and add items")));
//       return;
//     }
//     TableOrderStorage.assignOrderToTable(selectedTable!, currentOrder);
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (_) => const TableDashboardPage()),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//           title: const Text("Order Form"),
//           backgroundColor: Colors.deepPurpleAccent),
//       body: Column(
//         children: [
//           if (currentOrder.isNotEmpty)
//             Container(
//               margin: const EdgeInsets.all(12),
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                   color: Colors.deepPurpleAccent,
//                   borderRadius: BorderRadius.circular(16)),
//               child: Column(
//                 children: [
//                   ...currentOrder.map((item) => Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text("${item.menuItem.name} x${item.quantity}",
//                               style: const TextStyle(color: Colors.white)),
//                           Text("Rs ${item.menuItem.price * item.quantity}",
//                               style: const TextStyle(color: Colors.white)),
//                         ],
//                       )),
//                   const SizedBox(height: 10),
//                   DropdownButton<String>(
//                     value: selectedTable,
//                     hint: const Text("Select Table",
//                         style: TextStyle(color: Colors.white)),
//                     items: [
//                       'V1',
//                       'V2',
//                       'V3',
//                       'V4',
//                       'A1',
//                       'A2',
//                       'A3',
//                       'A4',
//                       'T1',
//                       'T2',
//                       'T3'
//                     ]
//                         .map((t) => DropdownMenuItem(value: t, child: Text(t)))
//                         .toList(),
//                     onChanged: (v) => setState(() => selectedTable = v),
//                     dropdownColor: Colors.deepPurpleAccent,
//                   ),
//                   const SizedBox(height: 10),
//                   ElevatedButton(
//                       onPressed: assignTable, child: const Text("Assign Table"))
//                 ],
//               ),
//             ),
//           Expanded(
//               child: MenuListPage(
//             onAdd: addToOrder,
//           ))
//         ],
//       ),
//     );
//   }
// }

// // ===================== MENU LIST =====================
// class MenuListPage extends StatelessWidget {
//   final void Function(MenuItem, int) onAdd;
//   const MenuListPage({required this.onAdd, super.key});

//   @override
//   Widget build(BuildContext context) {
//     final items = [
//       MenuItem(id: 1, name: "Chicken MoMo", price: 150, image: ""),
//       MenuItem(id: 2, name: "Veg Chowmein", price: 120, image: ""),
//       MenuItem(id: 3, name: "Coca-Cola", price: 80, image: ""),
//       MenuItem(id: 4, name: "Cold Coffee", price: 150, image: ""),
//     ];

//     return ListView.builder(
//       itemCount: items.length,
//       itemBuilder: (context, index) {
//         final item = items[index];
//         return ListTile(
//           title: Text(item.name),
//           subtitle: Text("Rs ${item.price}"),
//           trailing: IconButton(
//               icon: const Icon(Icons.add),
//               onPressed: () {
//                 showDialog(
//                     context: context,
//                     builder: (_) =>
//                         QuantityDialog(menuItem: item, onAdd: onAdd));
//               }),
//         );
//       },
//     );
//   }
// }

// // ===================== QUANTITY DIALOG =====================
// class QuantityDialog extends StatefulWidget {
//   final MenuItem menuItem;
//   final void Function(MenuItem, int) onAdd;
//   const QuantityDialog(
//       {required this.menuItem, required this.onAdd, super.key});

//   @override
//   State<QuantityDialog> createState() => _QuantityDialogState();
// }

// class _QuantityDialogState extends State<QuantityDialog> {
//   int quantity = 1;
//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: Text(widget.menuItem.name),
//       content: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           IconButton(
//               onPressed: () =>
//                   setState(() => quantity = quantity > 1 ? quantity - 1 : 1),
//               icon: const Icon(Icons.remove)),
//           Text(quantity.toString()),
//           IconButton(
//               onPressed: () => setState(() => quantity++),
//               icon: const Icon(Icons.add)),
//         ],
//       ),
//       actions: [
//         ElevatedButton(
//             onPressed: () {
//               widget.onAdd(widget.menuItem, quantity);
//               Navigator.pop(context);
//             },
//             child: const Text("Add"))
//       ],
//     );
//   }
// }

// // ===================== TABLE DASHBOARD =====================
// class TableDashboardPage extends StatelessWidget {
//   const TableDashboardPage({super.key});

//   void viewOrders(BuildContext context, String table) {
//     final orders = TableOrderStorage.getOrders(table);
//     Navigator.push(
//         context,
//         MaterialPageRoute(
//             builder: (_) =>
//                 ViewTableOrdersPage(tableName: table, orders: orders)));
//   }

//   void clearTable(BuildContext context, String table) {
//     TableOrderStorage.clearTable(table);
//     ScaffoldMessenger.of(context)
//         .showSnackBar(SnackBar(content: Text("$table cleared")));
//   }

//   @override
//   Widget build(BuildContext context) {
//     final halls = {
//       'VIP Hall': ['V1', 'V2', 'V3', 'V4'],
//       'Main Hall': ['A1', 'A2', 'A3', 'A4'],
//       'Terrace': ['T1', 'T2', 'T3'],
//     };

//     return Scaffold(
//       appBar: AppBar(
//           title: const Text("Table Dashboard"),
//           backgroundColor: Colors.deepPurpleAccent),
//       body: ListView(
//         padding: const EdgeInsets.all(16),
//         children: halls.entries.map((entry) {
//           final hall = entry.key;
//           final tables = entry.value;
//           return Card(
//             margin: const EdgeInsets.symmetric(vertical: 12),
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(hall,
//                       style: const TextStyle(
//                           fontSize: 18, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 8),
//                   Wrap(
//                     spacing: 12,
//                     children: tables.map((t) {
//                       final occupied =
//                           TableOrderStorage.getOrders(t).isNotEmpty;
//                       return Container(
//                         padding: const EdgeInsets.all(8),
//                         width: 120,
//                         decoration: BoxDecoration(
//                             color: occupied
//                                 ? Colors.orange.shade100
//                                 : Colors.white,
//                             border: Border.all(
//                                 color: occupied ? Colors.orange : Colors.grey),
//                             borderRadius: BorderRadius.circular(8)),
//                         child: Column(
//                           children: [
//                             Text(t),
//                             Text(occupied ? "Occupied" : "Vacant"),
//                             ElevatedButton(
//                                 onPressed: () => viewOrders(context, t),
//                                 child: const Text("View Orders")),
//                             OutlinedButton(
//                                 onPressed: occupied
//                                     ? () => clearTable(context, t)
//                                     : null,
//                                 child: const Text("Clear"))
//                           ],
//                         ),
//                       );
//                     }).toList(),
//                   )
//                 ],
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }
// }

// // ===================== VIEW TABLE ORDERS =====================
// class ViewTableOrdersPage extends StatelessWidget {
//   final String tableName;
//   final List<OrderItem> orders;
//   const ViewTableOrdersPage(
//       {required this.tableName, required this.orders, super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//           title: Text("Orders for $tableName"),
//           backgroundColor: Colors.deepPurpleAccent),
//       body: orders.isEmpty
//           ? const Center(child: Text("No orders"))
//           : ListView.builder(
//               itemCount: orders.length,
//               itemBuilder: (context, index) {
//                 final item = orders[index];
//                 return ListTile(
//                   title: Text(item.menuItem.name),
//                   subtitle: Text("Quantity: ${item.quantity}"),
//                 );
//               },
//             ),
//     );
//   }
// }

// // ===================== MAIN =====================
// void main() {
//   runApp(MaterialApp(
//       home: const OrderManagementPage(), debugShowCheckedModeBanner: false));
// }
