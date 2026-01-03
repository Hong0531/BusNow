import 'package:flutter/material.dart';

class RouteBeomgye extends StatefulWidget {
  const RouteBeomgye({super.key});

  @override
  State<RouteBeomgye> createState() => _RouteBeomgyeState();
}

class _RouteBeomgyeState extends State<RouteBeomgye> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Route Beomgye'),
        centerTitle: true,
      ),
    );
  }
}
