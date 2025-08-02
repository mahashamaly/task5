import 'task5.dart';

class Student {
  static int _idCounter = 1;

  final int id;
  String _name;
  double _grade;
  String? _email;
  String? _address;
  String? _phone;

  // Constructor
  Student({required String name, required double grade})
      : _name = name,
        id = _idCounter++,
        _grade = grade;

  // Getters
  String get name => _name;
  double get grade => _grade;
  String? get email => _email;
  String? get address => _address;
  String? get phone => _phone;

  // Setters
  set name(String newName) => _name = newName;

  set grade(double newGrade) {
    if (newGrade >= 0 && newGrade <= 100) {
      _grade = newGrade;
    } else {
      print('Invalid grade! Must be between 0 and 100.');
    }
  }

  set email(String? newEmail) => _email = newEmail;
  set address(String? newAddress) => _address = newAddress;
  set phone(String? newPhone) => _phone = newPhone;

  // Method to check if student passed
  bool isPassed() => _grade >= 60;

  @override
  String toString() {
    return 'ID: $id, Name: $_name, Grade: $_grade, '
           'Email: ${_email ?? "N/A"}, '
           'Address: ${_address ?? "N/A"}, '
           'Phone: ${_phone ?? "N/A"}';
  }
}

// Function to search students by grade
List<Student> searchStudentsByGrade(List<Student> students, double value, bool greaterThan) {
  return students.where((student) =>
      greaterThan ? student.grade > value : student.grade < value).toList();
}