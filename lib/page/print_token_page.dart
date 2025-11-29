import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'order_form.dart'; // your existing OrderItem & MenuItem classes

class PrintTokenPage extends StatelessWidget {
  final String tableName;
  final List<OrderItem> items; // store the items properly

  const PrintTokenPage({
    super.key,
    required this.tableName,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Print Token - $tableName")),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.print),
          label: const Text("Print Token"),
          onPressed: () {
            if (items.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("No items to print!")),
              );
              return;
            }
            _generateAndPrintToken();
          },
        ),
      ),
    );
  }

  Future<void> _generateAndPrintToken() async {
    final pdf = pw.Document();
    final now = DateTime.now();
    final formattedTime =
        "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.roll57,
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Center(
                child: pw.Text(
                  "KOT Token",
                  style: pw.TextStyle(
                      fontSize: 16, fontWeight: pw.FontWeight.bold),
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Text("Table: $tableName",
                  style: const pw.TextStyle(fontSize: 13)),
              pw.Text("Time: $formattedTime",
                  style: const pw.TextStyle(fontSize: 13)),
              pw.Divider(),
              pw.Text("Items:", style: const pw.TextStyle(fontSize: 14)),
              pw.SizedBox(height: 4),
              ...items.map(
                (o) => pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(o.menuItem.name),
                    pw.Text("x${o.quantity}"),
                  ],
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Center(
                child: pw.Text(
                  "----- END -----",
                  style: const pw.TextStyle(fontSize: 12),
                ),
              )
            ],
          );
        },
      ),
    );

    // Show print dialog
    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }
}
