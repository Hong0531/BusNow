// // ignore_for_file: use_build_context_synchronously

// import 'package:flutter/material.dart';
// import 'package:hkt_2023_driver_service/screen/login_screen.dart';
// import '../components/my_login_button.dart';
// import '../components/my_textfield.dart';

// /*

// L O G I N P A G E

// This is the RegisterScreen, the first page the user will see based off what was configured in the main.dart file.
// This is a minimal aesthetic design, but feel free to decorate it to fit your app.

// When considering loggin users into your app, you must consider AUTHENTICATION:

// - email sign in
// - google sign in
// - apple sign in
// - facebook sign in, etc
// ~``
// There are many authentication services including firebase. This is highly dependent on your needs.

// Once the user is authenticated, they ~`are directed to the homepage.

// */

// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   // text editing controllers
//   final usernameController = TextEditingController();
//   final userIdController = TextEditingController();
//   final phoneNumberController = TextEditingController();
//   final passwordController = TextEditingController();
//   final passwordMatchController = TextEditingController();

//   // sign user in method
//   Future<void> signUserUp() async {
//     final url = Uri.parse('http://61.83.168.2:9080/hk/login.php');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[300],
//       body: SafeArea(
//         child: Center(
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const SizedBox(height: 50),

//                 // logo
//                 Icon(
//                   Icons.supervised_user_circle_rounded,
//                   size: 80,
//                   color: Colors.grey[900],
//                 ),

//                 const SizedBox(height: 50),

//                 // welcome back, you've been missed!
//                 Text(
//                   'Let\'s create account for you!',
//                   style: TextStyle(
//                     color: Colors.grey[700],
//                     fontSize: 16,
//                   ),
//                 ),

//                 const SizedBox(height: 25),

//                 // username textfield
//                 MyTextField(
//                   controller: usernameController,
//                   hintText: 'Username',
//                   obscureText: false,
//                 ),

//                 const SizedBox(height: 10),

//                 // id textfield
//                 MyTextField(
//                   controller: userIdController,
//                   hintText: 'Email',
//                   obscureText: false,
//                 ),

//                 const SizedBox(height: 10),

//                 // phoneNumber textfield
//                 MyTextField(
//                   controller: phoneNumberController,
//                   hintText: 'Phone Number',
//                   obscureText: false,
//                 ),

//                 const SizedBox(height: 10),

//                 // password textfield
//                 MyTextField(
//                   controller: passwordController,
//                   hintText: 'Password',
//                   obscureText: true,
//                 ),

//                 const SizedBox(height: 10),

//                 // password match textfield
//                 MyTextField(
//                   controller: passwordMatchController,
//                   hintText: 'Confirm Password',
//                   obscureText: true,
//                 ),

//                 const SizedBox(height: 25),

//                 // sign up button
//                 MyButton(
//                   onTap: signUserUp,
//                 ),

//                 const SizedBox(height: 50),

//                 // Already have an account?, Login now!
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       'Already have an account?',
//                       style: TextStyle(color: Colors.grey[700]),
//                     ),
//                     const SizedBox(width: 4),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => const LoginScreen(),
//                           ),
//                         );
//                       },
//                       child: const Text(
//                         'Login now',
//                         style: TextStyle(
//                           color: Colors.blue,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 50),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
