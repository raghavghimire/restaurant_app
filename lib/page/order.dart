// // import 'package:flutter/material.dart';
// // import 'package:food_app/page/token_preview.dart';
// // import 'package:food_app/service/api_service.dart';
// // // import 'reports_page.dart';
// // // import 'token_preview_page.dart';
// // // import '../services/api_service.dart';

// // class OrdersPage extends StatefulWidget {
// //   @override
// //   _OrdersPageState createState() => _OrdersPageState();
// // }

// // class _OrdersPageState extends State<OrdersPage> {
// //   ApiService api = ApiService();
// //   List<Map<String, dynamic>> orders = [];
// //   bool loading = false;

// //   void fetchOrders() async {
// //     setState(() => loading = true);
// //     try {
// //       final response = await api.get('/api/orders');
// //       setState(() => orders = List<Map<String, dynamic>>.from(response.data));
// //     } catch (e) {
// //       print(e);
// //     } finally {
// //       setState(() => loading = false);
// //     }
// //   }

// //   @override
// //   void initState() {
// //     super.initState();
// //     fetchOrders();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text("Orders"), actions: [
// //         IconButton(
// //             icon: Icon(Icons.list),
// //             onPressed: () => Navigator.pushNamed(context, '/reports'))
// //       ]),
// //       body: loading
// //           ? Center(child: CircularProgressIndicator())
// //           : ListView.builder(
// //               itemCount: orders.length,
// //               itemBuilder: (_, i) {
// //                 final order = orders[i];
// //                 return ListTile(
// //                   title: Text('Order #${order['id']}'),
// //                   subtitle: Text('Total: ${order['total']}'),
// //                   trailing: IconButton(
// //                     icon: Icon(Icons.print),
// //                     onPressed: () => Navigator.push(
// //                         context,
// //                         MaterialPageRoute(
// //                             builder: (_) => TokenPreviewPage(order: order))),
// //                   ),
// //                 );
// //               },
// //             ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:food_app/service/localstrorage.dart';
// import 'package:food_app/page/token_preview.dart';

// class OrdersPage extends StatefulWidget {
//   @override
//   _OrdersPageState createState() => _OrdersPageState();
// }

// class _OrdersPageState extends State<OrdersPage> {
//   List<Map<String, dynamic>> orders = [];
//   bool loading = false;

//   void fetchOrders() async {
//     setState(() => loading = true);

//     final domain = await LocalStorageService.getData('domain');
//     final token = await LocalStorageService.getData('userToken');

//     if (domain == null || token == null) {
//       print("Missing domain or token");
//       setState(() => loading = false);
//       return;
//     }

//     try {
//       final response = await Dio().get(
//         '$domain/api/orders',
//         options: Options(headers: {'Authorization': 'Bearer $token'}),
//       );

//       setState(() => orders = List<Map<String, dynamic>>.from(response.data));
//     } catch (e) {
//       print(e);
//     } finally {
//       setState(() => loading = false);
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     fetchOrders();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Orders"),
//       ),
//       body: loading
//           ? Center(child: CircularProgressIndicator())
//           : ListView.builder(
//               itemCount: orders.length,
//               itemBuilder: (_, i) {
//                 final order = orders[i];
//                 return ListTile(
//                   title: Text('Order #${order['id']}'),
//                   subtitle: Text('Total: ${order['total']}'),
//                   trailing: IconButton(
//                     icon: Icon(Icons.print),
//                     onPressed: () => Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                             builder: (_) => TokenPreviewPage(order: order))),
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }
