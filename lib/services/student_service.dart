import 'package:capstone_proj/models/student.dart';
import 'package:capstone_proj/data/sample_data.dart';

class StudentService {
  static final StudentService _instance = StudentService._internal();
  late List<Student> _students;
  Student? _currentStudent;

  StudentService._internal() {
    _students = List.from(SampleData.students);
  }

  factory StudentService() {
    return _instance;
  }

  // Get all students
  List<Student> getAllStudents() {
    return List.from(_students);
  }

  // Get student by ID
  Student? getStudentById(String id) {
    try {
      return _students.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }

  // Authenticate student by ID (simple ID-based auth)
  Future<bool> authenticateStudent(String studentId) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    Student? student = getStudentById(studentId);
    if (student != null && student.isActive) {
      _currentStudent = student;
      return true;
    }
    return false;
  }

  // Get current logged-in student
  Student? getCurrentStudent() {
    return _currentStudent;
  }

  // Check if student is logged in
  bool isStudentLoggedIn() {
    return _currentStudent != null;
  }

  // Logout student
  Future<void> logoutStudent() async {
    _currentStudent = null;
  }

  // Search student
  List<Student> searchStudent(String query) {
    String lowerQuery = query.toLowerCase();
    return _students
        .where(
          (s) =>
              s.id.toLowerCase().contains(lowerQuery) ||
              s.name.toLowerCase().contains(lowerQuery) ||
              s.email.toLowerCase().contains(lowerQuery),
        )
        .toList();
  }

  // Get active students
  List<Student> getActiveStudents() {
    return _students.where((s) => s.isActive).toList();
  }

  // Get total number of students
  int getTotalStudents() {
    return _students.length;
  }

  // Get active borrowers count
  int getActiveBorrowerCount() {
    return _students.where((s) => s.isActive).length;
  }

  // Add new student
  Future<bool> addStudent(Student student) async {
    if (_students.any((s) => s.id == student.id)) {
      return false; // Student ID already exists
    }
    _students.add(student);
    return true;
  }

  // Update student
  Future<bool> updateStudent(Student student) async {
    int index = _students.indexWhere((s) => s.id == student.id);
    if (index != -1) {
      _students[index] = student;
      if (_currentStudent?.id == student.id) {
        _currentStudent = student;
      }
      return true;
    }
    return false;
  }

  // Deactivate student
  Future<bool> deactivateStudent(String studentId) async {
    int index = _students.indexWhere((s) => s.id == studentId);
    if (index != -1) {
      _students[index] = _students[index].copyWith(isActive: false);
      if (_currentStudent?.id == studentId) {
        _currentStudent = null;
      }
      return true;
    }
    return false;
  }

  // Delete student
  Future<bool> deleteStudent(String studentId) async {
    int initialLength = _students.length;
    _students.removeWhere((s) => s.id == studentId);
    bool removed = _students.length < initialLength;
    if (removed && _currentStudent?.id == studentId) {
      _currentStudent = null;
    }
    return removed;
  }

  // Get student stats
  Map<String, int> getStudentStats() {
    return {
      'total': _students.length,
      'active': _students.where((s) => s.isActive).length,
      'inactive': _students.where((s) => !s.isActive).length,
    };
  }
}
