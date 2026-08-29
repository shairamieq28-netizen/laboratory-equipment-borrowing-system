import 'package:intl/intl.dart';

class Student {
  final String id; // Student ID (like 2026-00101)
  final String name;
  final String course;
  final int yearLevel;
  final String email;
  final String phone;
  final bool isActive;
  final DateTime enrollmentDate;

  Student({
    required this.id,
    required this.name,
    required this.course,
    required this.yearLevel,
    required this.email,
    required this.phone,
    this.isActive = true,
    DateTime? enrollmentDate,
  }) : enrollmentDate = enrollmentDate ?? DateTime.now();

  // Copy with method for updates
  Student copyWith({
    String? id,
    String? name,
    String? course,
    int? yearLevel,
    String? email,
    String? phone,
    bool? isActive,
    DateTime? enrollmentDate,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      course: course ?? this.course,
      yearLevel: yearLevel ?? this.yearLevel,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      isActive: isActive ?? this.isActive,
      enrollmentDate: enrollmentDate ?? this.enrollmentDate,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'course': course,
      'yearLevel': yearLevel,
      'email': email,
      'phone': phone,
      'isActive': isActive,
      'enrollmentDate': enrollmentDate.toIso8601String(),
    };
  }

  // Display name for student ID
  String get displayId => id;

  // Get student initials for avatar
  String get initials {
    List<String> nameParts = name.split(' ');
    return nameParts.length >= 2
        ? '${nameParts[0][0]}${nameParts[1][0]}'
        : name[0];
  }

  // Format enrollment date
  String get formattedEnrollmentDate {
    return DateFormat('MMM dd, yyyy').format(enrollmentDate);
  }
}
