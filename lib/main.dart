import 'package:flutter/material.dart';
// import 'package:slicing_praktikum/pages/home_page.dart';
import 'package:slicing_praktikum/pages/login_page.dart';
// import 'package:slicing_praktikum/pages/login_page.dart';

void main() => runApp(
  const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Directionality(textDirection: TextDirection.ltr, child: LoginPage()),
  ),
);
