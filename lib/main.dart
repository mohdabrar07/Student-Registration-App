import 'package:flutter/material.dart';
import 'screens/registration_screen.dart'; // Import your first screen
import 'package:studentregisterationapp/screens/registration_screen.dart';
import 'screens/home_screen.dart';


void main() {
  runApp(StudentApp());
}

class StudentApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Portal',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(), // This tells Flutter to start here
    );
  }
}