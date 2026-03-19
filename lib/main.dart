import 'package:apllication_6/HomeScreen.dart';
import 'package:apllication_6/check.dart';
import 'package:flutter/material.dart';
import 'package:apllication_6/MainScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Check());
  }
}
