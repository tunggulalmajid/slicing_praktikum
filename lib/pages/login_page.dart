// import 'package:flutter/material.dart';
// import 'package:slicing_praktikum/pages/home_page.dart';

// class LoginPage extends StatelessWidget {
//   LoginPage({super.key});
//   final TextEditingController _usernameController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.all(20.0),
//           child: Column(
//             spacing: 15,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Container(
//                 width: 300,
//                 height: 300,
//                 alignment: Alignment.center,
//                 margin: EdgeInsets.only(top: 20, bottom: 50),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(20),
//                   image: DecorationImage(
//                     fit: BoxFit.cover,
//                     image: AssetImage("assets/foto.png"),
//                   ),
//                 ),
//               ),

//               Row(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   Text(
//                     "Login",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(fontWeight: FontWeight.w900, fontSize: 30),
//                   ),
//                 ],
//               ),

//               TextField(
//                 controller: _usernameController,
//                 decoration: InputDecoration(
//                   hintText: "Username",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(15)),
//                   ),
//                 ),
//               ),
//               TextField(
//                 decoration: InputDecoration(
//                   hintText: "Password",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(15)),
//                   ),
//                 ),
//               ),

//               Row(
//                 children: [
//                   Expanded(
//                     child: FilledButton(
//                       style: ButtonStyle(
//                         fixedSize: WidgetStatePropertyAll(
//                           Size(double.infinity, 50),
//                         ),
//                         backgroundColor: WidgetStateColor.resolveWith(
//                           (states) => Colors.blue,
//                         ),
//                       ),
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder:
//                                 (context) => HomePage(
//                                   username: _usernameController.text,
//                                 ),
//                           ),
//                         );
//                       },
//                       child: Text(
//                         "Login",
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
