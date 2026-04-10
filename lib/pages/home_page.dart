import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final String username;
  HomePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back),
        title: Text("WhatApp", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Text("hai, $username"),
    );
  }
}
