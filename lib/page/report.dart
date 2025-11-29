// import 'package:flutter/material.dart';
// import 'package:food_app/service/api_service.dart';
// // import '../services/api_service.dart';

// class ReportsPage extends StatefulWidget {
//   @override
//   _ReportsPageState createState() => _ReportsPageState();
// }

// class _ReportsPageState extends State<ReportsPage> {
//   ApiService api = ApiService();
//   List<Map<String, dynamic>> reports = [];
//   bool loading = false;

//   void fetchReports() async {
//     setState(() => loading = true);
//     try {
//       final response = await api.get('/api/reports');
//       setState(() => reports = List<Map<String, dynamic>>.from(response.data));
//     } catch (e) {
//       print(e);
//     } finally {
//       setState(() => loading = false);
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     fetchReports();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Reports")),
//       body: loading
//           ? Center(child: CircularProgressIndicator())
//           : ListView.builder(
//               itemCount: reports.length,
//               itemBuilder: (_, i) {
//                 final report = reports[i];
//                 return ListTile(
//                   title: Text('Order #${report['orderId']}'),
//                   subtitle: Text('Total: ${report['total']}'),
//                 );
//               },
//             ),
//     );
//   }
// }
