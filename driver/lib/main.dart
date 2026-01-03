import 'package:flutter/material.dart';
import 'package:hkt_2023_driver_service/screen/login_screen.dart';
import 'package:hkt_2023_driver_service/screen/service_screen.dart';

void main() {
  // lets run our app
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      // this is bringing us to the LoginPage first
      home: ServiceScreen(),
    );
  }
}
