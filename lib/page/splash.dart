// import 'package:flutter/material.dart';
// import 'package:food_app/service/localstrorage.dart';
// //

// class SplashPage extends StatefulWidget {
//   @override
//   _SplashPageState createState() => _SplashPageState();
// }

// class _SplashPageState extends State<SplashPage> {
//   @override
//   void initState() {
//     super.initState();
//     checkAppFlow();
//   }

//   void checkAppFlow() async {
//     final tenantId = await LocalStorageService.getData('tenantId');
//     if (tenantId == null) {
//       Navigator.pushReplacementNamed(context, '/register');
//     } else {
//       Navigator.pushReplacementNamed(context, '/login');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(body: Center(child: CircularProgressIndicator()));
//   }
// }
