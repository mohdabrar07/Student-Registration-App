import 'package:flutter/material.dart';
import '../models/student_model.dart';

class StudentDetailsScreen extends StatelessWidget {
  final Student student; // This holds the data passed from the list

  // Constructor: This "demands" a student object when the screen is created
  StudentDetailsScreen({required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(student.fullName)),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 50,
                child: Text(student.fullName[0], style: TextStyle(fontSize: 40)),
              ),
            ),
            SizedBox(height: 20),
            detailItem("Email", student.email),
            detailItem("Phone", student.phone),
            detailItem("Course", student.course),
            detailItem("Gender", student.gender),
            detailItem("Address", student.address),
          ],
        ),
      ),
    );
  }

  // A small helper widget to keep the code clean
  Widget detailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
          Text(value, style: TextStyle(fontSize: 18)),
          Divider(),
        ],
      ),
    );
  }
}