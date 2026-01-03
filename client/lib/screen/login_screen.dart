// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hkt_2023_user_service/screen/service_screen.dart';
import '../components/my_login_button.dart';
import '../components/my_textfield.dart';
import '../config/app_config.dart';
import 'package:http/http.dart' as http;

/*

L O G I N P A G E

*/

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // text editing controllers
  final usernameController = TextEditingController();

  final passwordController = TextEditingController();

  // sign user in method
  Future<void> signUserIn() async {
    final url = Uri.parse(AppConfig.loginEndpoint);
    // try connection
    try {
      final response = await http.post(url, body: {
        'id': usernameController.text,
        'pwd': passwordController.text,
      });
      // check connection status
      if (response.statusCode == 200) {
        // get data from database
        final data = jsonDecode(response.body);
        // check my data
        debugPrint('MovedData : $data');
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ServiceScreen(),
          ),
        );
      }
    } catch (error) {
      // id or pwd is different
      debugPrint('[ERROR] : $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 50),

                // logo
                Icon(
                  Icons.bus_alert,
                  size: 100,
                  color: Colors.grey[900],
                ),

                const SizedBox(height: 50),

                // welcome back, you've been missed!
                Text(
                  'Welcome back you\'ve been missed!',
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 25),

                // username textfield
                MyTextField(
                  controller: usernameController,
                  hintText: 'Username',
                  obscureText: false,
                ),

                const SizedBox(height: 10),

                // password textfield
                MyTextField(
                  controller: passwordController,
                  hintText: 'Password',
                  obscureText: true,
                ),

                const SizedBox(height: 25),

                // sign in button
                MyButton(
                  onTap: signUserIn,
                ),

                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
