// import 'package:flutter/material.dart';
// import 'package:food_app/model/order_storage.dart';
// import 'package:food_app/page/add_payment.dart';
// import 'package:food_app/page/order_form.dart';
// import 'package:food_app/page/print_preview.dart';
// import 'package:food_app/page/token_print.dart';

// class OrderReportPage extends StatefulWidget {
//   final List orders;

//   const OrderReportPage({super.key, required this.orders});

//   @override
//   State<OrderReportPage> createState() => _OrderReportPageState();
// }

// class _OrderReportPageState extends State<OrderReportPage> {
//   @override
//   Widget build(BuildContext context) {
//     final orders = OrderStorage.orders; // always use live data

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Order Report'),
//         centerTitle: true,
//         backgroundColor: Colors.deepPurpleAccent,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.delete_forever),
//             tooltip: 'Clear All Orders',
//             onPressed: () {
//               OrderStorage.clearOrders();
//               setState(() {}); // refresh UI
//             },
//           ),
//         ],
//       ),
//       body: orders.isEmpty
//           ? const Center(
//               child: Text(
//                 'No orders yet!',
//                 style: TextStyle(fontSize: 18, color: Colors.grey),
//               ),
//             )
//           : SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               padding: const EdgeInsets.all(16),
//               child: Row(
//                 children: List.generate(orders.length, (index) {
//                   final order = orders[index];
//                   // ... rest of your UI
//                   final tableName = "Table ${index + 1}";
//                   final status = index % 2 == 0 ? "Preparing" : "Pending";
//                   final isPreparing = status == "Preparing";

//                   return Container(
//                     width: 280,
//                     margin: const EdgeInsets.only(right: 16),
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(16),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black12,
//                           blurRadius: 6,
//                           offset: const Offset(0, 3),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Header (Table Name + Status)
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               tableName,
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 18,
//                               ),
//                             ),
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 10, vertical: 4),
//                               decoration: BoxDecoration(
//                                 color: isPreparing
//                                     ? Colors.blue.shade100
//                                     : Colors.orange.shade100,
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               child: Text(
//                                 status,
//                                 style: TextStyle(
//                                   color:
//                                       isPreparing ? Colors.blue : Colors.orange,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 10),
//                         Text(
//                           "Order Items (${order.quantity})",
//                           style: TextStyle(
//                               fontSize: 14,
//                               color: Colors.grey.shade600,
//                               fontWeight: FontWeight.w500),
//                         ),
//                         const SizedBox(height: 10),

//                         // Order item box
//                         Container(
//                           padding: const EdgeInsets.all(10),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(
//                                 color: Colors.grey.shade300, width: 1),
//                           ),
//                           child: Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       order.menuItem.name,
//                                       style: const TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 16),
//                                     ),
//                                     Text(
//                                       "x${order.quantity}",
//                                       style: const TextStyle(
//                                           color: Colors.grey, fontSize: 14),
//                                     ),
//                                     const SizedBox(height: 6),
//                                     Row(
//                                       children: [
//                                         Container(
//                                           padding: const EdgeInsets.symmetric(
//                                               horizontal: 8, vertical: 4),
//                                           decoration: BoxDecoration(
//                                             color: Colors.grey.shade100,
//                                             borderRadius:
//                                                 BorderRadius.circular(8),
//                                           ),
//                                           child: const Text("Pending",
//                                               style: TextStyle(
//                                                   color: Colors.grey,
//                                                   fontSize: 12)),
//                                         ),
//                                         const SizedBox(width: 6),
//                                         TextButton(
//                                           style: TextButton.styleFrom(
//                                             minimumSize: Size.zero,
//                                             padding: const EdgeInsets.symmetric(
//                                                 horizontal: 8, vertical: 4),
//                                           ),
//                                           onPressed: () {},
//                                           child: const Text("Mark as Served",
//                                               style: TextStyle(fontSize: 12)),
//                                         ),
//                                       ],
//                                     )
//                                   ],
//                                 ),
//                               ),
//                               Column(
//                                 children: [
//                                   IconButton(
//                                     icon: const Icon(Icons.edit,
//                                         size: 18, color: Colors.blue),
//                                     onPressed: () {},
//                                   ),
//                                   IconButton(
//                                     icon: const Icon(Icons.delete,
//                                         size: 18, color: Colors.red),
//                                     onPressed: () {},
//                                   ),
//                                 ],
//                               )
//                             ],
//                           ),
//                         ),

//                         const SizedBox(height: 16),

//                         // Bottom buttons
//                         Wrap(
//                           spacing: 10,
//                           runSpacing: 10,
//                           children: [
//                             GestureDetector(
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (_) => const InvoicePage(),
//                                   ),
//                                 );
//                               },
//                               child: _bottomButton(
//                                   Icons.receipt_long,
//                                   "Create Invoice",
//                                   Colors.green.shade100,
//                                   Colors.green),
//                             ),
//                             GestureDetector(
//                               onTap: () {
//                                 if (OrderStorage.orders.isEmpty) {
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     const SnackBar(
//                                       content:
//                                           Text("No orders to create a ticket."),
//                                       backgroundColor: Colors.red,
//                                     ),
//                                   );
//                                   return;
//                                 }
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (_) => TicketPreviewPage(
//                                       items: OrderStorage.orders,
//                                     ),
//                                   ),
//                                 );
//                               },
//                               child: _bottomButton(
//                                 Icons.print,
//                                 "Create Ticket",
//                                 Colors.green.shade100,
//                                 Colors.green,
//                               ),
//                             ),
//                             _bottomButton(Icons.add_circle, "Add Item",
//                                 Colors.blue.shade100, Colors.blue),
//                             _bottomButton(Icons.cancel, "Cancel",
//                                 Colors.orange.shade100, Colors.orange),
//                             _bottomButton(Icons.delete_forever, "Delete",
//                                 Colors.red.shade100, Colors.red),
//                           ],
//                         ),
//                       ],
//                     ),
//                   );
//                 }),
//               ),
//             ),
//     );
//   }

//   Widget _bottomButton(
//       IconData icon, String text, Color bgColor, Color textColor) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: bgColor,
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, color: textColor, size: 16),
//           const SizedBox(width: 4),
//           Text(text,
//               style: TextStyle(
//                   color: textColor, fontWeight: FontWeight.w600, fontSize: 12)),
//         ],
//       ),
//     );
//   }
// }

// // ================== INVOICE PAGE ==================

// class InvoicePage extends StatefulWidget {
//   const InvoicePage({super.key});

//   @override
//   State<InvoicePage> createState() => _InvoicePageState();
// }

// class _InvoicePageState extends State<InvoicePage> {
//   double? paidAmount;
//   String? paymentMethod;

//   @override
//   Widget build(BuildContext context) {
//     final bool paymentAdded = paidAmount != null && paymentMethod != null;

//     // ✅ Fetch user-added orders from storage
//     final orderItems = OrderStorage.orders.map((order) {
//       return {
//         "name": order.menuItem.name,
//         "qty": order.quantity,
//         "price": order.menuItem.price,
//       };
//     }).toList();

//     // ✅ Calculate all amounts dynamically
//     double subtotal = orderItems.fold(
//       0.0,
//       (sum, item) => sum + ((item['qty'] as num) * (item['price'] as num)),
//     );
//     double serviceCharge = subtotal * 0.10;
//     double tax = (subtotal + serviceCharge) * 0.13;
//     double total = subtotal + serviceCharge + tax;

//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         title: const Text("Back to Sales"),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => Navigator.pop(context),
//         ),
//         actions: const [
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 16),
//             child: Chip(
//               label: Text(
//                 "DRAFT",
//                 style: TextStyle(
//                     fontWeight: FontWeight.bold, color: Colors.black54),
//               ),
//               backgroundColor: Color(0xFFEFEFEF),
//             ),
//           )
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // ===== Sale Items Card =====
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(16),
//               decoration: _cardDecoration(),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text("Sale Items",
//                       style:
//                           TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                   const SizedBox(height: 10),

//                   // ✅ Display all ordered items dynamically
//                   ...orderItems.map((item) => _itemRow(
//                         item['name'].toString(),
//                         (item['qty'] as num).toInt(),
//                         (item['price'] as num).toDouble(),
//                       )),

//                   const Divider(),
//                   _priceRow("Subtotal:", subtotal),
//                   _priceRow("Service Charge (10%):", serviceCharge),
//                   _priceRow("Tax (13%):", tax),
//                   const Divider(),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text("Total:",
//                           style: TextStyle(
//                               fontWeight: FontWeight.bold, fontSize: 16)),
//                       Text("Rs ${total.toStringAsFixed(2)}",
//                           style: const TextStyle(
//                               fontWeight: FontWeight.bold, fontSize: 16)),
//                     ],
//                   ),

//                   // ✅ Show payment info if added
//                   if (paymentAdded) ...[
//                     const SizedBox(height: 10),
//                     Container(
//                       padding: const EdgeInsets.all(10),
//                       decoration: BoxDecoration(
//                         color: Colors.green.shade50,
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text("Paid by $paymentMethod",
//                               style: const TextStyle(
//                                   color: Colors.green,
//                                   fontWeight: FontWeight.w600)),
//                           Text("Rs ${paidAmount!.toStringAsFixed(2)}",
//                               style: const TextStyle(
//                                   color: Colors.green,
//                                   fontWeight: FontWeight.w600)),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ],
//               ),
//             ),

//             const SizedBox(height: 20),

//             // ===== Actions Below Sale Items =====
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(16),
//               decoration: _cardDecoration(),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   const Text("Actions",
//                       style:
//                           TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                   const SizedBox(height: 12),

//                   // ✅ Add Payment
//                   ElevatedButton.icon(
//                     onPressed: () async {
//                       final result = await Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => const AddPaymentPage(),
//                         ),
//                       );

//                       if (result is Map<String, dynamic>) {
//                         setState(() {
//                           paidAmount = result['amount'];
//                           paymentMethod = result['method'];
//                         });
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(
//                             content: Text("Payment added successfully."),
//                             backgroundColor: Colors.green,
//                           ),
//                         );
//                       }
//                     },
//                     icon: const Icon(Icons.payment),
//                     label: const Text("Add Payment"),
//                   ),

//                   const SizedBox(height: 8),

//                   // ✅ Complete Sale
//                   ElevatedButton.icon(
//                     onPressed: paymentAdded
//                         ? () {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                 content: Text("Sale completed!"),
//                                 backgroundColor: Colors.blue,
//                               ),
//                             );
//                           }
//                         : null,
//                     icon: const Icon(Icons.check_circle),
//                     label: const Text("Complete Sale"),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green,
//                       foregroundColor: Colors.white,
//                     ),
//                   ),

//                   const SizedBox(height: 8),

//                   // ✅ Cancel Sale
//                   ElevatedButton.icon(
//                     onPressed: () {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                           content: Text("Sale cancelled."),
//                           backgroundColor: Colors.red,
//                         ),
//                       );
//                     },
//                     icon: const Icon(Icons.cancel),
//                     label: const Text("Cancel Sale"),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.red,
//                       foregroundColor: Colors.white,
//                     ),
//                   ),

//                   const SizedBox(height: 8),

//                   // ✅ Print Receipt
//                   OutlinedButton.icon(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => ReceiptPreviewPage(
//                             items: orderItems,
//                             totalAmount: total,
//                             paymentMethod: paymentMethod,
//                             paidAmount: paidAmount,
//                           ),
//                         ),
//                       );
//                     },
//                     icon: const Icon(Icons.print),
//                     label: const Text("Print Receipt"),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ===== Helper Widgets =====
//   Widget _itemRow(String name, int qty, double price) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 8),
//       padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
//       decoration: BoxDecoration(
//         color: Colors.grey[50],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Expanded(child: Text(name)),
//           Text("Qty: $qty"),
//           Text("Rs ${(qty * price).toStringAsFixed(2)}"),
//         ],
//       ),
//     );
//   }

//   Widget _priceRow(String label, double value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 2),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(label),
//           Text("Rs ${value.toStringAsFixed(2)}"),
//         ],
//       ),
//     );
//   }

//   BoxDecoration _cardDecoration() {
//     return BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(12),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black12,
//           blurRadius: 5,
//           offset: const Offset(0, 2),
//         ),
//       ],
//     );
//   }
// }
// file: lib/page/order_report.dart
import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:food_app/page/order_form.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart'; // uses TableOrderStorage, OrderItem, MenuItem

/// OrderReportPage - ONE CARD PER TABLE (horizontal scroll)
class OrderReportPage extends StatefulWidget {
  const OrderReportPage({super.key});

  @override
  State<OrderReportPage> createState() => _OrderReportPageState();
}

class _OrderReportPageState extends State<OrderReportPage> {
  @override
  Widget build(BuildContext context) {
    final tableKeys =
        TableOrderStorage.tableOrders.keys.toList().reversed.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Report'),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            tooltip: 'Clear All Orders',
            onPressed: () {
              _confirmClearAll();
            },
          ),
        ],
      ),
      body: TableOrderStorage.tableOrders.values.every((l) => l.isEmpty)
          ? const Center(
              child: Text(
                'No orders yet!',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(16),
              child: Row(
                children: List.generate(tableKeys.length, (index) {
                  final tableName = tableKeys[index];
                  final orders =
                      TableOrderStorage.getOrders(tableName).reversed.toList();
                  //  final orders = TableOrderStorage.getOrders(tableName);
                  final guests = TableOrderStorage.getGuestCount(tableName);

                  // If table has no orders, show a small empty card
                  if (orders.isEmpty) {
                    return Container(
                      width: 280,
                      margin: const EdgeInsets.only(right: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(tableName,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 18)),
                          const SizedBox(height: 12),
                          const Text('No Orders',
                              style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    );
                  }

                  final status = index % 2 == 0 ? "Preparing" : "Pending";
                  final isPreparing = status == "Preparing";

                  // compute total quantity and table total
                  final totalQty =
                      orders.fold<int>(0, (s, o) => s + o.quantity);
                  final tableTotal = orders.fold<double>(
                      0.0, (s, o) => s + (o.menuItem.price * o.quantity));

                  return Container(
                    width: 320,
                    margin: const EdgeInsets.only(right: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header (Table Name + Status)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              tableName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: isPreparing
                                    ? Colors.blue.shade100
                                    : Colors.orange.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                status,
                                style: TextStyle(
                                  color:
                                      isPreparing ? Colors.blue : Colors.orange,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Order Items ($totalQty)",
                          style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                              fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 10),

                        // Items list box
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: Colors.grey.shade300, width: 1),
                          ),
                          child: Column(
                            children: orders.map((order) {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    // item details
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            order.menuItem.name,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16),
                                          ),
                                          Text(
                                            "x${order.quantity}  •  Rs ${order.menuItem.price.toStringAsFixed(0)}",
                                            style: const TextStyle(
                                                color: Colors.grey,
                                                fontSize: 14),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // small actions per item (optional)
                                    Column(
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.edit,
                                              size: 18, color: Colors.blue),
                                          onPressed: () {
                                            _editOrderItem(tableName, order);
                                          },
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.delete,
                                              size: 18, color: Colors.red),
                                          onPressed: () {
                                            _removeOrderItem(tableName, order);
                                          },
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),

                        const SizedBox(height: 12),
                        // table totals / guests row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Guests: $guests",
                                style: const TextStyle(color: Colors.black54)),
                            Text("Rs ${tableTotal.toStringAsFixed(2)}",
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),

                        const SizedBox(height: 14),

                        // Bottom buttons (wrap)
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            GestureDetector(
                              onTap: () {
                                // Open Invoice for this table
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => InvoicePage(
                                      tableName: tableName,
                                      items: orders,
                                    ),
                                  ),
                                );
                              },
                              child: _bottomButton(
                                  Icons.receipt_long,
                                  "Create Invoice",
                                  Colors.green.shade100,
                                  Colors.green),
                            ),
                            GestureDetector(
                              onTap: () {
                                // Create Ticket (use all items of table)
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => TicketPreviewPage(
                                      tableName: tableName,
                                      items: orders,
                                    ),
                                  ),
                                );
                              },
                              child: _bottomButton(
                                Icons.print,
                                "Create Ticket",
                                Colors.green.shade100,
                                Colors.green,
                              ),
                            ),
                            GestureDetector(
                              onTap: () async {
                                // Add Item: show simple dialog to add custom item to this table
                                final result = await showDialog<OrderItem?>(
                                  context: context,
                                  builder: (ctx) => _AddCustomItemDialog(),
                                );
                                if (result != null) {
                                  setState(() {
                                    final existing =
                                        TableOrderStorage.getOrders(tableName);
                                    existing.add(result);
                                    TableOrderStorage.assignOrderToTable(
                                        tableName,
                                        existing,
                                        TableOrderStorage.getGuestCount(
                                            tableName));
                                  });
                                }
                              },
                              child: _bottomButton(Icons.add_circle, "Add Item",
                                  Colors.blue.shade100, Colors.blue),
                            ),
                            GestureDetector(
                              onTap: () {
                                // Cancel -> just clear the table (or mark canceled)
                                _confirmCancelTable(tableName);
                              },
                              child: _bottomButton(Icons.cancel, "Cancel",
                                  Colors.orange.shade100, Colors.orange),
                            ),
                            GestureDetector(
                              onTap: () {
                                // Delete -> remove table orders
                                _confirmDeleteTable(tableName);
                              },
                              child: _bottomButton(Icons.delete_forever,
                                  "Delete", Colors.red.shade100, Colors.red),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),
    );
  }

  // small helper widget for buttons
  Widget _bottomButton(
      IconData icon, String text, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: textColor, size: 16),
          const SizedBox(width: 4),
          Text(text,
              style: TextStyle(
                  color: textColor, fontWeight: FontWeight.w600, fontSize: 12)),
        ],
      ),
    );
  }

  // Confirm clear all
  void _confirmClearAll() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Clear all orders?"),
        content: const Text("This will remove orders from all tables."),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text("No")),
          ElevatedButton(
              onPressed: () {
                // clear all tables
                for (var k in TableOrderStorage.tableOrders.keys) {
                  TableOrderStorage.tableOrders[k] = [];
                  TableOrderStorage.tableGuests[k] = 0;
                }
                setState(() {});
                Navigator.pop(ctx);
              },
              child: const Text("Yes"))
        ],
      ),
    );
  }

  // Confirm delete table
  void _confirmDeleteTable(String tableName) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Delete orders for $tableName?"),
        content: const Text("This will remove all items for this table."),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text("No")),
          ElevatedButton(
              onPressed: () {
                TableOrderStorage.tableOrders[tableName] = [];
                TableOrderStorage.tableGuests[tableName] = 0;
                setState(() {});
                Navigator.pop(ctx);
              },
              child: const Text("Delete"))
        ],
      ),
    );
  }

  // Confirm cancel (keeps orders but marks zero guests) - you can change to clear
  void _confirmCancelTable(String tableName) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Cancel sale for $tableName?"),
        content: const Text("This will mark sale as cancelled for this table."),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text("No")),
          ElevatedButton(
              onPressed: () {
                // Here we simply clear the table (you can implement different logic)
                TableOrderStorage.tableOrders[tableName] = [];
                TableOrderStorage.tableGuests[tableName] = 0;
                setState(() {});
                Navigator.pop(ctx);
              },
              child: const Text("Confirm"))
        ],
      ),
    );
  }

  // Edit an existing order item: simple qty edit dialog
  void _editOrderItem(String tableName, OrderItem order) {
    showDialog(
      context: context,
      builder: (ctx) {
        int newQty = order.quantity;
        return AlertDialog(
          title: Text("Edit ${order.menuItem.name}"),
          content: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                  onPressed: () {
                    if (newQty > 1) setState(() => newQty--);
                  },
                  icon: const Icon(Icons.remove_circle_outline)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(newQty.toString(),
                    style: const TextStyle(fontSize: 18)),
              ),
              IconButton(
                  onPressed: () => setState(() => newQty++),
                  icon: const Icon(Icons.add_circle_outline)),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text("Cancel")),
            ElevatedButton(
                onPressed: () {
                  // apply
                  final items = TableOrderStorage.getOrders(tableName);
                  final idx = items.indexWhere((o) => identical(o, order));
                  if (idx >= 0) {
                    items[idx].quantity = newQty;
                    TableOrderStorage.assignOrderToTable(tableName, items,
                        TableOrderStorage.getGuestCount(tableName));
                    setState(() {});
                  }
                  Navigator.pop(ctx);
                },
                child: const Text("Save"))
          ],
        );
      },
    );
  }

  // Remove a single OrderItem from a table
  void _removeOrderItem(String tableName, OrderItem order) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Remove item?"),
        content: Text("Remove ${order.menuItem.name} from $tableName ?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text("No")),
          ElevatedButton(
              onPressed: () {
                final items = TableOrderStorage.getOrders(tableName);
                items.remove(order);
                TableOrderStorage.assignOrderToTable(tableName, items,
                    TableOrderStorage.getGuestCount(tableName));
                setState(() {});
                Navigator.pop(ctx);
              },
              child: const Text("Yes")),
        ],
      ),
    );
  }
}

/// Add Custom Item dialog (creates a simple MenuItem + OrderItem)
class _AddCustomItemDialog extends StatefulWidget {
  @override
  State<_AddCustomItemDialog> createState() => _AddCustomItemDialogState();
}

class _AddCustomItemDialogState extends State<_AddCustomItemDialog> {
  final _nameCtl = TextEditingController();
  final _priceCtl = TextEditingController();
  int qty = 1;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Add Item"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameCtl,
            decoration: const InputDecoration(labelText: "Item name"),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _priceCtl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Price (Rs)"),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                  onPressed: () {
                    if (qty > 1) setState(() => qty--);
                  },
                  icon: const Icon(Icons.remove_circle_outline)),
              Text(qty.toString(), style: const TextStyle(fontSize: 18)),
              IconButton(
                  onPressed: () => setState(() => qty++),
                  icon: const Icon(Icons.add_circle_outline)),
            ],
          )
        ],
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel")),
        ElevatedButton(
            onPressed: () {
              final name = _nameCtl.text.trim();
              final price = double.tryParse(_priceCtl.text.trim()) ?? 0.0;
              if (name.isEmpty || price <= 0) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text("Provide valid name and price")));
                return;
              }
              // create temporary MenuItem (id using timestamp)
              final menu = MenuItem(
                  id: DateTime.now().millisecondsSinceEpoch,
                  name: name,
                  price: price,
                  image: '');
              final order = OrderItem(menuItem: menu, quantity: qty);
              Navigator.pop(context, order);
            },
            child: const Text("Add"))
      ],
    );
  }
}

/// ----------------- Invoice Page -----------------
/// Accepts a tableName and list of OrderItem, calculates subtotal, service charge and tax
class InvoicePage extends StatefulWidget {
  final String tableName;
  final List<OrderItem> items;

  const InvoicePage({super.key, required this.tableName, required this.items});

  @override
  State<InvoicePage> createState() => _InvoicePageState();
}

class _InvoicePageState extends State<InvoicePage> {
  double? paidAmount;
  String? paymentMethod;

  @override
  Widget build(BuildContext context) {
    final orderItems = widget.items
        .map((o) => {
              "name": o.menuItem.name,
              "qty": o.quantity,
              "price": o.menuItem.price
            })
        .toList();

    double subtotal = orderItems.fold(
        0.0, (s, i) => s + (i['qty'] as int) * (i['price'] as double));
    double serviceCharge = subtotal * 0.10; // 10%
    double tax = (subtotal + serviceCharge) * 0.13; // 13%
    double total = subtotal + serviceCharge + tax;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Back to Sales"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Chip(
              label: Text(
                "DRAFT",
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.black54),
              ),
              backgroundColor: Color(0xFFEFEFEF),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Sale Items Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: _cardDecoration(),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("Sale Items - ${widget.tableName}",
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              // items
              ...orderItems.map((item) => _itemRow(item['name'] as String,
                  (item['qty'] as int), (item['price'] as double))),
              const Divider(),
              _priceRow("Subtotal:", subtotal),
              _priceRow("Service Charge (10%):", serviceCharge),
              _priceRow("Tax (13%):", tax),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Total:",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text("Rs ${total.toStringAsFixed(2)}",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
              if (paidAmount != null && paymentMethod != null) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(8)),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Paid by $paymentMethod",
                            style: const TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.w600)),
                        Text("Rs ${paidAmount!.toStringAsFixed(2)}",
                            style: const TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.w600)),
                      ]),
                ),
              ]
            ]),
          ),
          const SizedBox(height: 20),

          // Actions card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: _cardDecoration(),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text("Actions",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const AddPaymentPage()),
                      );
                      if (result is Map<String, dynamic>) {
                        setState(() {
                          paidAmount = result['amount'] as double?;
                          paymentMethod = result['method'] as String?;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text("Payment added successfully."),
                                backgroundColor: Colors.green));
                      }
                    },
                    icon: const Icon(Icons.payment),
                    label: const Text("Add Payment"),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: (paidAmount != null && paymentMethod != null)
                        ? () {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text("Sale completed!"),
                                    backgroundColor: Colors.blue));
                            // you can add logic to clear this table after completion
                            TableOrderStorage.tableOrders[widget.tableName] =
                                [];
                            TableOrderStorage.tableGuests[widget.tableName] = 0;
                            Navigator.pop(context);
                          }
                        : null,
                    icon: const Icon(Icons.check_circle),
                    label: const Text("Complete Sale"),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text("Sale cancelled."),
                          backgroundColor: Colors.red));
                    },
                    icon: const Icon(Icons.cancel),
                    label: const Text("Cancel Sale"),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () {
                      // Open receipt preview (TicketPreviewPage can act as receipt preview)
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TicketPreviewPage(
                            tableName: widget.tableName,
                            items: widget.items,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.print),
                    label: const Text("Print Receipt"),
                  ),
                ]),
          ),
        ]),
      ),
    );
  }

  Widget _itemRow(String name, int qty, double price) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      decoration: BoxDecoration(
          color: Colors.grey[50], borderRadius: BorderRadius.circular(8)),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Expanded(child: Text(name)),
        Text("Qty: $qty"),
        Text("Rs ${(qty * price).toStringAsFixed(2)}"),
      ]),
    );
  }

  Widget _priceRow(String label, double value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Text(label), Text("Rs ${value.toStringAsFixed(2)}")]),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: Colors.black12, blurRadius: 5, offset: const Offset(0, 2))
        ]);
  }
}

/// ----------------- AddPaymentPage -----------------
class AddPaymentPage extends StatefulWidget {
  const AddPaymentPage({super.key});

  @override
  State<AddPaymentPage> createState() => _AddPaymentPageState();
}

class _AddPaymentPageState extends State<AddPaymentPage> {
  final _amountCtl = TextEditingController();
  String method = 'Cash';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Payment")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(
            controller: _amountCtl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Amount (Rs)"),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: method,
            items: const [
              DropdownMenuItem(value: 'Cash', child: Text('Cash')),
              DropdownMenuItem(value: 'eSewa', child: Text('eSewa')),
              DropdownMenuItem(value: 'Khalti', child: Text('Khalti')),
              DropdownMenuItem(value: 'Card', child: Text('Card')),
            ],
            onChanged: (v) => setState(() => method = v ?? 'Cash'),
            decoration: const InputDecoration(labelText: "Method"),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
              onPressed: () {
                final amt = double.tryParse(_amountCtl.text.trim()) ?? 0.0;
                if (amt <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Enter valid amount")));
                  return;
                }
                Navigator.pop(context, {'amount': amt, 'method': method});
              },
              child: const Text("Add Payment"))
        ]),
      ),
    );
  }
}

/// ----------------- Ticket / Receipt Preview -----------------
// import 'package:flutter/material.dart';
// import 'package:food_app/page/order_form.dart'; // OrderItem

class TicketPreviewPage extends StatelessWidget {
  final String tableName;
  final List<OrderItem> items;

  const TicketPreviewPage({
    super.key,
    required this.tableName,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final reversedItems = items.reversed.toList();

    final subtotal = reversedItems.fold<double>(
        0.0, (s, o) => s + (o.menuItem.price * o.quantity));
    final tax = subtotal * 0.04;
    final service = subtotal * 0.04;
    final total = subtotal + tax + service;

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      appBar: AppBar(
        title: const Text("Thermal Ticket (58mm)"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.3,
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () async {
              await _printTicket(
                  context, reversedItems, subtotal, tax, service, total);
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text("Kutumba Restaurant",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              const Text("Hetauda"),
              const Text("Vat No.: 1231231232"),
              const Text("Contact: 9800000000"),
              const SizedBox(height: 6),
              const Text("KITCHEN ORDER TICKET",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              _divider(),
              Row(children: [
                Expanded(child: Text("Order No: #1")),
                Expanded(
                    child:
                        Text("Table: $tableName", textAlign: TextAlign.right))
              ]),
              Row(children: [
                Expanded(
                    child: Text("Date: ${_formatDateTime(DateTime.now())}")),
                const Expanded(
                    child: Text("Miti: २०८२-०५-२३", textAlign: TextAlign.right))
              ]),
              const Row(children: [
                Expanded(child: Text("Guests: 0")),
                Expanded(child: Text("Items: 1", textAlign: TextAlign.right))
              ]),
              const Row(children: [
                Expanded(
                    child: Row(children: [
                  Text("Status: "),
                  Chip(
                      label: Text("Completed"),
                      padding: EdgeInsets.zero,
                      visualDensity: VisualDensity(vertical: -4))
                ]))
              ]),
              const SizedBox(height: 8),
              _divider(),
              Row(children: const [
                Expanded(child: Text("Qty  Item")),
                Text("Price")
              ]),
              const SizedBox(height: 6),
              Column(
                children: reversedItems
                    .map((i) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                  child: Text(
                                      "${i.quantity}x  ${i.menuItem.name}")),
                              Text((i.menuItem.price * i.quantity)
                                  .toStringAsFixed(2)),
                            ],
                          ),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 10),
              _divider(),
              _priceRow("Subtotal:", subtotal),
              _priceRow("Tax (4%):", tax),
              _priceRow("Service (4%):", service),
              const SizedBox(height: 4),
              _priceRow("Total:", total, isBold: true),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () async {
                    await _printTicket(
                        context, reversedItems, subtotal, tax, service, total);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.print, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------- helpers ----------
  Widget _divider() =>
      const Divider(height: 20, thickness: 1, color: Colors.black54);

  Widget _priceRow(String label, double value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text("Rs ${value.toStringAsFixed(2)}",
              style: TextStyle(
                  fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }

  // ---------- printing ----------
  Future<void> _printTicket(
    BuildContext context,
    List<OrderItem> reversedItems,
    double subtotal,
    double tax,
    double service,
    double total,
  ) async {
    final pdf = pw.Document();

    // Use 58mm width and a tall height to allow the receipt to be long.
    final pageWidth = 58 * PdfPageFormat.mm;
    final pageHeight = 200 * PdfPageFormat.mm;
    final pageFormat = PdfPageFormat(pageWidth, pageHeight, marginAll: 6);

    // dynamic date/time used in PDF
    final now = DateTime.now();
    final formattedDate = _formatDateTime(now);

    pdf.addPage(
      pw.Page(
          pageFormat: pageFormat,
          build: (pw.Context ctx) {
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Center(
                    child: pw.Text("Kutumba Restaurant",
                        style: pw.TextStyle(
                            fontSize: 14, fontWeight: pw.FontWeight.bold))),
                pw.SizedBox(height: 2),
                pw.Center(child: pw.Text("Hetauda")),
                pw.Center(child: pw.Text("Vat No.: 1231231232")),
                pw.Center(child: pw.Text("Contact: 9800000000")),
                pw.SizedBox(height: 6),
                pw.Center(
                    child: pw.Text("KITCHEN ORDER TICKET",
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold))),
                pw.SizedBox(height: 6),
                pw.Divider(),
                pw.Text("Order No: #1"),
                pw.Text("Table: $tableName"),
                pw.Text("Date: $formattedDate"),
                pw.Text("Guests: 0"),
                pw.Text("Status: Completed"),
                pw.SizedBox(height: 6),
                pw.Divider(),
                pw.Row(children: [
                  pw.Expanded(child: pw.Text("Qty  Item")),
                  pw.Text("Price")
                ]),
                pw.SizedBox(height: 4),
                ...reversedItems.map((i) {
                  final name = "${i.menuItem.name}";
                  final qtyPrice =
                      (i.menuItem.price * i.quantity).toStringAsFixed(2);
                  return pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Expanded(child: pw.Text("${i.quantity}x $name")),
                        pw.Text(qtyPrice),
                      ]);
                }),
                pw.SizedBox(height: 6),
                pw.Divider(),
                _pdfPriceRow("Subtotal:", subtotal),
                _pdfPriceRow("Tax (4%):", tax),
                _pdfPriceRow("Service (4%):", service),
                pw.Divider(),
                _pdfPriceRow("Total:", total, isBold: true),
                pw.SizedBox(height: 8),
                pw.Center(child: pw.Text("Thank you!")),
              ],
            );
          }),
    );

    await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async => pdf.save());
  }

  pw.Widget _pdfPriceRow(String label, double value, {bool isBold = false}) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Text(label,
            style: pw.TextStyle(
                fontWeight:
                    isBold ? pw.FontWeight.bold : pw.FontWeight.normal)),
        pw.Text(value.toStringAsFixed(2),
            style: pw.TextStyle(
                fontWeight:
                    isBold ? pw.FontWeight.bold : pw.FontWeight.normal)),
      ],
    );
  }

  // small helper to format date-time nicely
  static String _formatDateTime(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    final hh = dt.hour.toString().padLeft(2, '0');
    final mm = dt.minute.toString().padLeft(2, '0');
    return "$y-$m-$d $hh:$mm";
  }
}
