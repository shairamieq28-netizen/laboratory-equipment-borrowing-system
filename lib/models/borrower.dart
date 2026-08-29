/// Borrower (Student) model for laboratory system
class Borrower {
  final String id; // Student ID
  final String name;
  final String course;
  final String yearLevel;
  final String email;
  final String phone;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final bool isActive;

  Borrower({
    required this.id,
    required this.name,
    required this.course,
    required this.yearLevel,
    required this.email,
    required this.phone,
    required this.createdAt,
    this.updatedAt,
    this.isActive = true,
  });

  /// Create a copy of this Borrower with some fields replaced
  Borrower copyWith({
    String? id,
    String? name,
    String? course,
    String? yearLevel,
    String? email,
    String? phone,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
  }) {
    return Borrower(
      id: id ?? this.id,
      name: name ?? this.name,
      course: course ?? this.course,
      yearLevel: yearLevel ?? this.yearLevel,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
    );
  }

  /// Convert to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'course': course,
      'yearLevel': yearLevel,
      'email': email,
      'phone': phone,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'isActive': isActive,
    };
  }

  @override
  String toString() => 'Borrower(id: $id, name: $name, course: $course)';
}
