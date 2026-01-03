import 'package:flutter/material.dart';
import 'package:hkt_2023_user_service/screen/route.beomgye.dart';
import 'package:hkt_2023_user_service/screen/route_anyang.dart';

class ServiceScreen extends StatefulWidget {
  const ServiceScreen({Key? key}) : super(key: key);

  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {
  String _selectedButton = ''; // Variable to keep track of the selected button

  // when the button pressed
  void _onButtonPressed(String buttonValue) {
    if (_selectedButton == buttonValue) {
      _selectedButton = '';
    } else {
      _selectedButton = buttonValue;
      debugPrint('[LOG] : $buttonValue SELECTED.');

      // Check the value of buttonValue and navigate to the corresponding screen
      if (buttonValue == 'ROUTE ANYANG') {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => RouteAnyang()),
        );
      } else if (buttonValue == 'ROUTE BEOMGYE') {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const RouteBeomgye()),
        );
      }
    }
  }

  // get route info for send
  Widget _buildButton(String buttonValue) {
    return SizedBox(
      width: 250.0,
      height: 250.0,
      child: ElevatedButton(
        onPressed: () => _onButtonPressed(buttonValue),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 32.0),
          minimumSize: const Size(250.0, 250.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          // if button is seleted, change button's color to grey
          // ignore: deprecated_member_use
        ),
        child: Text(
          buttonValue,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 30.0),
        ),
      ),
    );
  }

  // UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Service'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildButton('ROUTE ANYANG'),
            const SizedBox(height: 16),
            _buildButton('ROUTE BEOMGYE'),
          ],
        ),
      ),
    );
  }
}
