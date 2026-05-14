class Student {
  String fullName;
  String email;
  String phone;
  String course;
  String gender;
  String dob;
  String address;

  Student({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.course,
    required this.gender,
    required this.dob,
    required this.address,
  });
}

// This global list will hold our data for now
List<Student> studentList = [];