import 'package:flutter/material.dart';
import '../models/student_model.dart'; // Import your model
import 'student_list_screen.dart';
import 'package:flutter/services.dart';
class RegistrationScreen extends StatefulWidget {
  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  // 1. The GlobalKey identifies the form for validation
  final _formKey = GlobalKey<FormState>();

  // 2. Controllers to grab text from fields
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _dobController = TextEditingController();
  // 3. Variables for dropdown/selection
 String? _selectedCourse;
String _selectedGender = 'Male';
DateTime? _selectedDate;
List<String> courses = ['Computer Science', 'Information Science', 'Mechanical', 'Civil'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student Registration")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey, // This "links" our key to the form
          child: ListView(
            children: [
              
              // Full Name Field
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: "Full Name"),
                validator: (value) {
                  if (value == null || value.isEmpty) return "Please enter name";
                  return null;
                },
              ),
              
              SizedBox(height: 10),

              // Email Field
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(labelText: "Email"),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                if (value == null || value.isEmpty) return "Please enter an email";
                // Regular Expression for Email
                String pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
                RegExp regExp = RegExp(pattern);
                if (!regExp.hasMatch(value)) {
                  return "Enter a valid email address";
                }
                return null;
              },
              ),

              SizedBox(height: 20),

              TextFormField(
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly, // Only allows numbers
                  LengthLimitingTextInputFormatter(10),   // Stops at 10 characters
                ],
                controller: _phoneController,
                decoration: InputDecoration(
                  labelText: "Phone Number",
                  hintText: "Enter 10 digit number",
                ),
                keyboardType: TextInputType.phone, // Shows the number pad
                validator: (value) {
                if (value == null || value.isEmpty) return "Please enter phone number";
                // Regular Expression for 10-digit phone number
                String pattern = r'^[0-9]{10}$';
                RegExp regExp = RegExp(pattern);
                if (!regExp.hasMatch(value)) {
                  return "Phone number must be exactly 10 digits";
                }
                return null;
              },
              ),

              SizedBox(height: 20),

              TextFormField(
                controller: _addressController,
                decoration: InputDecoration(labelText: "address"),
                validator: (value) {
                  if (value == null || value.isEmpty) return "Please enter address";
                  return null;
                },
              ),
              // Course Dropdown
              SizedBox(height: 20),

              const Text("Gender", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    Radio(
                      value: 'Male',
                      groupValue: _selectedGender,
                      onChanged: (val) => setState(() => _selectedGender = val as String),
                    ),
                    const Text("Male"),
                    Radio(
                      value: 'Female',
                      groupValue: _selectedGender,
                      onChanged: (val) => setState(() => _selectedGender = val as String),
                    ),
                    const Text("Female"),
                  ],
                ),
                SizedBox(height: 10),

                TextFormField(

                controller: _dobController,

                readOnly: true, // Prevents user from typing manually

                decoration: const InputDecoration(

                  labelText: "Date of Birth",

                  suffixIcon: Icon(Icons.calendar_today),

                ),

                onTap: () async {

                  // This opens the built-in Flutter calendar

                  DateTime? pickedDate = await showDatePicker(

                    context: context,

                    initialDate: DateTime.now(),

                    firstDate: DateTime(1900), // Earliest year

                    lastDate: DateTime.now(),  // Latest date is today

                  );



                  if (pickedDate != null) {

                    setState(() {

                      _selectedDate = pickedDate;

                      // Format the date to show in the text field (YYYY-MM-DD)

                      _dobController.text = "${pickedDate.toLocal()}".split(' ')[0];

                    });

                  }

                },

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please select your Date of Birth";
                  }
                  return null;
                },

              ),

              SizedBox(height: 20),

              DropdownButtonFormField(
                decoration: InputDecoration(labelText: "Select Course"),
                value: _selectedCourse,
                items: courses.map((course) {
                  return DropdownMenuItem(value: course, child: Text(course));
                }).toList(),
                onChanged: (val) => setState(() => _selectedCourse = val as String?),
              ),

              SizedBox(height: 30),

              // Submit Button
              ElevatedButton(
                onPressed: _saveData,
                child: Text("Submit Registration"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _saveData() {
  if (_formKey.currentState!.validate()) {
    // 1. Create the student object using the latest values
    Student newStudent = Student(
      fullName: _nameController.text,
      email: _emailController.text,
      phone: _phoneController.text,
      course: _selectedCourse ?? "N/A",
      gender: _selectedGender,        // From the radio buttons
      dob: _dobController.text,       // From the date picker controller
      address: _addressController.text,
    );

    // 2. Update the state (adds to the list and refreshes UI)
    setState(() {
      studentList.add(newStudent);
    });

    // 3. Feedback and Navigation
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Student Added Successfully!"),
        backgroundColor: Colors.green,
      ),
    );

    // 4. Move to the List Screen immediately
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => StudentListScreen()),
    );
  }
}
@override
void dispose() {
  _nameController.dispose();
  _emailController.dispose();
  _phoneController.dispose();
  _addressController.dispose();
  _dobController.dispose(); // Clean up the DOB controller
  super.dispose();
}
}