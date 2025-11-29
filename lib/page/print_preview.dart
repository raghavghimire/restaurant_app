// import 'package:flutter/material.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:pdf/pdf.dart' as pdf;
// import 'package:printing/printing.dart';

// class ReceiptPreviewPage extends StatelessWidget {
//   final List<Map<String, dynamic>> items;
//   final double totalAmount;
//   final String? paymentMethod;
//   final double? paidAmount;

//   const ReceiptPreviewPage({
//     super.key,
//     required this.items,
//     required this.totalAmount,
//     this.paymentMethod,
//     this.paidAmount,
//   });

//   Future<pw.Document> _generatePdf() async {
//     final doc = pw.Document();

//     doc.addPage(
//       pw.Page(
//         // 58 mm width and reasonable height (200 mm) for thermal ticket
//         pageFormat: pdf.PdfPageFormat(
//             58 * pdf.PdfPageFormat.mm, 200 * pdf.PdfPageFormat.mm,
//             marginAll: 6),
//         build: (context) {
//           final subtotal = totalAmount;
//           final tax = subtotal * 0.04;
//           final service = subtotal * 0.04;
//           final grandTotal = subtotal + tax + service;

//           return pw.Column(
//             crossAxisAlignment: pw.CrossAxisAlignment.start,
//             children: [
//               // ===== HEADER =====
//               pw.Center(
//                 child: pw.Column(
//                   children: [
//                     pw.Text(
//                       "Kutumba Restaurant",
//                       style: pw.TextStyle(
//                           fontSize: 14, fontWeight: pw.FontWeight.bold),
//                     ),
//                     pw.Text("Hetauda", style: const pw.TextStyle(fontSize: 9)),
//                     pw.Text("Vat No.: 1231231232",
//                         style: const pw.TextStyle(fontSize: 9)),
//                     pw.Text("Contact: 9800000000",
//                         style: const pw.TextStyle(fontSize: 9)),
//                     pw.SizedBox(height: 6),
//                     pw.Text(
//                       "KITCHEN ORDER TICKET",
//                       style: pw.TextStyle(
//                           fontSize: 10, fontWeight: pw.FontWeight.bold),
//                     ),
//                   ],
//                 ),
//               ),

//               pw.SizedBox(height: 6),
//               pw.Divider(),

//               // ===== ORDER DETAILS =====
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text("Order No: #1",
//                       style: const pw.TextStyle(fontSize: 9)),
//                   pw.Text("Table: Table 1",
//                       style: const pw.TextStyle(fontSize: 9)),
//                 ],
//               ),

//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text("Date: ${DateTime.now().toString().split(' ')[0]}",
//                       style: const pw.TextStyle(fontSize: 9)),
//                   pw.Text("Miti: २०८२-०७-२३",
//                       style: const pw.TextStyle(fontSize: 9)),
//                 ],
//               ),

//               pw.SizedBox(height: 4),
//               pw.Text("Guests: 0", style: const pw.TextStyle(fontSize: 9)),

//               pw.SizedBox(height: 4),
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text("Status:", style: const pw.TextStyle(fontSize: 9)),
//                   pw.Container(
//                     padding: const pw.EdgeInsets.symmetric(
//                         horizontal: 4, vertical: 1),
//                     decoration: pw.BoxDecoration(
//                       color: pdf.PdfColors.grey300,
//                       borderRadius: pw.BorderRadius.circular(4),
//                     ),
//                     child: pw.Text("Completed",
//                         style: const pw.TextStyle(fontSize: 8)),
//                   ),
//                   pw.Text("Items: ${items.length}",
//                       style: const pw.TextStyle(fontSize: 9)),
//                 ],
//               ),

//               pw.SizedBox(height: 6),
//               pw.Divider(),

//               // ===== ITEM LIST HEADER =====
//               pw.Row(
//                 mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                 children: [
//                   pw.Text("Qty Item",
//                       style: pw.TextStyle(
//                           fontWeight: pw.FontWeight.bold, fontSize: 9)),
//                   pw.Text("Price",
//                       style: pw.TextStyle(
//                           fontWeight: pw.FontWeight.bold, fontSize: 9)),
//                 ],
//               ),
//               pw.SizedBox(height: 4),

//               // ===== ITEM LIST =====
//               ...items.map((item) {
//                 final qty = (item['qty'] ?? 1) as num;
//                 final name = (item['name'] ?? '') as String;
//                 final price = (item['price'] ?? 0) as num;
//                 final lineTotal = qty * price;
//                 return pw.Row(
//                   mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//                   children: [
//                     pw.Expanded(
//                         child: pw.Text("${qty}x $name",
//                             style: const pw.TextStyle(fontSize: 9))),
//                     pw.Text(lineTotal.toStringAsFixed(2),
//                         style: const pw.TextStyle(fontSize: 9)),
//                   ],
//                 );
//               }),

//               pw.SizedBox(height: 6),
//               pw.Divider(),

//               // ===== TOTALS =====
//               pw.Text("Subtotal: ${subtotal.toStringAsFixed(2)}",
//                   style: const pw.TextStyle(fontSize: 9)),
//               pw.Text("Tax (4%): ${tax.toStringAsFixed(2)}",
//                   style: const pw.TextStyle(fontSize: 9)),
//               pw.Text("Service (4%): ${service.toStringAsFixed(2)}",
//                   style: const pw.TextStyle(fontSize: 9)),
//               pw.SizedBox(height: 6),
//               pw.Text(
//                 "Total: ${grandTotal.toStringAsFixed(2)}",
//                 style:
//                     pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
//               ),

//               // ===== PAYMENT =====
//               if (paymentMethod != null && paidAmount != null) ...[
//                 pw.SizedBox(height: 4),
//                 pw.Text("Payment Method: $paymentMethod",
//                     style: const pw.TextStyle(fontSize: 9)),
//                 pw.Text("Paid Amount: ${paidAmount!.toStringAsFixed(2)}",
//                     style: const pw.TextStyle(fontSize: 9)),
//               ],

//               pw.SizedBox(height: 8),

//               // ===== FOOTER =====
//               pw.Center(
//                 child: pw.Text(
//                   "Thank you! Visit Again 🙏",
//                   style:
//                       pw.TextStyle(fontSize: 9, fontStyle: pw.FontStyle.italic),
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );

//     // ✅ FIX: return the document
//     return doc;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Thermal Ticket Preview"),
//         backgroundColor: Colors.deepPurpleAccent,
//         centerTitle: true,
//       ),
//       body: PdfPreview(
//         canChangePageFormat: false,
//         canChangeOrientation: false,
//         build: (format) async {
//           final doc = await _generatePdf();
//           return doc.save();
//         },
//       ),
//     );
//   }
// }
