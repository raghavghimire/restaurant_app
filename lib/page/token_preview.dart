// import 'package:flutter/material.dart';
// import 'package:food_app/page/order_form.dart';
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';

// class TokenPreviewPage extends StatelessWidget {
//   final String tableName;
//   final List<OrderItem> items;
//   final int guests;
//   final DateTime date;

//   const TokenPreviewPage({
//     super.key,
//     required this.tableName,
//     required this.items,
//     this.guests = 1, required this.date,
  
//   }) 

//   // ignore: empty_constructor_bodies
//   @override
//   Widget build(BuildContext context) {
//     final reversedItems = items.reversed.toList();

//     final subtotal = reversedItems.fold<double>(
//         0.0, (s, o) => s + (o.menuItem.price * o.quantity));
//     final tax = subtotal * 0.04;
//     final service = subtotal * 0.04;
//     final total = subtotal + tax + service;

//     return Scaffold(
//       backgroundColor: const Color(0xfff5f5f5),
//       appBar: AppBar(
//         title: const Text("Token Preview"),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         elevation: 0.3,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.print),
//             onPressed: () async {
//               await _printToken(reversedItems, subtotal, tax, service, total);
//             },
//           )
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Container(
//           width: double.infinity,
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(12),
//             boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               const Text(
//                 "Kutumba Restaurant",
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 4),
//               const Text("Hetauda"),
//               const Text("Vat No.: 1231231232"),
//               const Text("Contact: 9800000000"),
//               const SizedBox(height: 6),
//               const Text(
//                 "TOKEN RECEIPT",
//                 style: TextStyle(fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 12),
//               _divider(),
//               Row(
//                 children: [
//                   Expanded(child: Text("Table: $tableName")),
//                   Expanded(
//                       child: Text(
//                           "Date: ${_formatDateTime(date)}",
//                           textAlign: TextAlign.right))
//                 ],
//               ),
//               Row(
//                 children: [
//                   Expanded(child: Text("Guests: $guests")),
//                   Expanded(
//                       child: Text("Items: ${items.length}",
//                           textAlign: TextAlign.right))
//                 ],
//               ),
//               const SizedBox(height: 8),
//               _divider(),
//               Row(children: const [
//                 Expanded(child: Text("Qty  Item")),
//                 Text("Price")
//               ]),
//               const SizedBox(height: 6),
//               Column(
//                 children: reversedItems
//                     .map((i) => Padding(
//                           padding: const EdgeInsets.symmetric(vertical: 2),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Expanded(
//                                   child:
//                                       Text("${i.quantity} x ${i.menuItem.name}")),
//                               Text((i.menuItem.price * i.quantity)
//                                   .toStringAsFixed(2)),
//                             ],
//                           ),
//                         ))
//                     .toList(),
//               ),
//               const SizedBox(height: 10),
//               _divider(),
//               _priceRow("Subtotal:", subtotal),
//               _priceRow("Tax (4%):", tax),
//               _priceRow("Service (4%):", service),
//               const SizedBox(height: 4),
//               _priceRow("Total:", total, isBold: true),
//               const SizedBox(height: 16),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ---------- Helpers ----------
//   Widget _divider() =>
//       const Divider(height: 20, thickness: 1, color: Colors.black54);

//   Widget _priceRow(String label, double value, {bool isBold = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 2),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(label,
//               style: TextStyle(
//                   fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
//           Text("Rs ${value.toStringAsFixed(2)}",
//               style: TextStyle(
//                   fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
//         ],
//       ),
//     );
//   }

//   // ---------- Printing ----------
//   Future<void> _printToken(
//       List<OrderItem> reversedItems, double subtotal, double tax, double service, double total) async {
//     final pdf = pw.Document();
//     final pageWidth = 58 * PdfPageFormat.mm;
//     final pageHeight = 200 * PdfPageFormat.mm;
//     final pageFormat = PdfPageFormat(pageWidth, pageHeight, marginAll: 6);

//     pdf.addPage(
//       pw.Page(
//         pageFormat: pageFormat,
//         build: (pw.Context context) {
//           return pw.Column(
//             crossAxisAlignment: pw.CrossAxisAlignment.start,
//             children: [
//               pw.Center(
//                   child: pw.Text("Kutumba Restaurant",
//                       style: pw.TextStyle(
//                           fontSize: 14, fontWeight: pw.FontWeight.bold))),
//               pw.SizedBox(height: 2),
//               pw.Center(child: pw.Text("Hetauda")),
//               pw.Center(child: pw.Text("Vat No.: 1231231232")),
//               pw.Center(child: pw.Text("Contact: 9800000000")),
//               pw.SizedBox(height: 6),
//               pw.Center(
//                   child: pw.Text("TOKEN RECEIPT",
//                       style: pw.TextStyle(fontWeight: pw.FontWeight.bold))),
//               pw.SizedBox(height: 6),
//               pw.Divider(),
//               pw.Text("Table: $tableName"),
//               pw.Text("Date: ${_formatDateTime(date)}"),
//               pw.Text("Guests: $guests"),
//               pw.SizedBox(height: 6),
//               pw.Divider(),
//               ...reversedItems.map((i) {
//                 return pw.Row(
//                     mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                     children: [
//                       pw.Expanded(child: pw.Text("${i.quantity} x ${i.menuItem.name}")),
//                       pw.Text((i.menuItem.price * i.quantity).toStringAsFixed(2)),
//                     ]);
//               }),
//               pw.SizedBox(height: 6),
//               pw.Divider(),
//               _pdfPriceRow("Subtotal:", subtotal),
//               _pdfPriceRow("Tax (4%):", tax),
//               _pdfPriceRow("Service (4%):", service),
//               pw.Divider(),
//               _pdfPriceRow("Total:", total, isBold: true),
//               pw.SizedBox(height: 8),
//               pw.Center(child: pw.Text("Thank you!")),
//             ],
//           );
//         },
//       ),
//     );

//     await Printing.layoutPdf(
//       onLayout: (PdfPageFormat format) async => pdf.save(),
//     );
//   }

//   pw.Widget _pdfPriceRow(String label, double value, {bool isBold = false}) {
//     return pw.Row(
//       mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//       children: [
//         pw.Text(label,
//             style: pw.TextStyle(
//                 fontWeight:
//                     isBold ? pw.FontWeight.bold : pw.FontWeight.normal)),
//         pw.Text(value.toStringAsFixed(2),
//             style: pw.TextStyle(
//                 fontWeight:
//                     isBold ? pw.FontWeight.bold : pw.FontWeight.normal)),
//       ],
//     );
//   }

//   // Format date-time
//   static String _formatDateTime(DateTime dt) {
//     final y = dt.year.toString().padLeft(4, '0');
//     final m = dt.month.toString().padLeft(2, '0');
//     final d = dt.day.toString().padLeft(2, '0');
//     final hh = dt.hour.toString().padLeft(2, '0');
//     final mm = dt.minute.toString().padLeft(2, '0');
//     return "$y-$m-$d $hh:$mm";
//   }
// }
