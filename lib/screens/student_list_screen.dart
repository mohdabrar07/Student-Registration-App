import 'package:flutter/material.dart';
import '../models/student_model.dart';
import 'student_details_screen.dart';

class StudentListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registered Students")),
      body: studentList.isEmpty
          ? Center(child: Text("No students registered yet!"))
          : ListView.builder(
              itemCount: studentList.length, // How many items in the list
              itemBuilder: (context, index) {
                // This runs for every student in the list
                final student = studentList[index];

                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: CircleAvatar(child: Text(student.fullName[0])), // First letter
                    title: Text(student.fullName),
                    subtitle: Text(student.course),
                    trailing: Icon(Icons.arrow_forward_ios, size: 14),
                    onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => StudentDetailsScreen(student: student),
                      ),
                    );
                  },
                  ),
                );
              },
            ),
    );
  }
}