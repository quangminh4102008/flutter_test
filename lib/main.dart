// lib/main.dart
import 'package:flutter/material.dart';
import 'pages/home_page.dart'; // Import trang home

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel App',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        fontFamily: 'Roboto', // Bạn có thể thêm font nếu muốn
      ),
      home: const HomePage(), // Trang bắt đầu là HomePage
      debugShowCheckedModeBanner: false,
    );
  }
}