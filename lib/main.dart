import 'package:flutter/material.dart';
import 'package:food_app/model/order.dart';
import 'package:food_app/page/order.dart';
import 'package:food_app/page/login_page.dart';
import 'package:food_app/page/registerpage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Restaurant App',
      debugShowCheckedModeBanner: false,
      initialRoute: '/register', // first screen to show
      routes: {
        '/register': (context) => RegisterPage(),
        '/login': (context) => LoginPage(),
        '/orders': (context) => OrdersPage(),
        '/home': (context) => OrdersPage(), // ✅ added /home route
      },
    );
  }
}

//yo chai ho project
