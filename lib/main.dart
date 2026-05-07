import 'package:flutter/material.dart';
import 'input_page.dart';

void main() {
  runApp(const GreenCampusApp());
}

class GreenCampusApp extends StatelessWidget {
  const GreenCampusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Green Campus Tracker',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: InputPage(),
    );
  }
}