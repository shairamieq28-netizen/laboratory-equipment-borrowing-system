/// Borrowing request model for tracking equipment borrowing transactions
class BorrowingRequest {
  final String id; // Transaction ID
  final String borrowerId; // Student ID
  final String borrowerName;
  final String equipmentId;
  final String equipmentName;
  final int quantity;
  final DateTime dateRequested;
  final DateTime borrowDate;
  final DateTime expectedReturnDate;
  final DateTime? actualReturnDate;
  final String purpose;
  final BorrowingStatus status;
  final String? notes;
  final DateTime createdAt;
  final DateTime? updatedAt;

  BorrowingRequest({
    required this.id,
    required this.borrowerId,
    required this.borrowerName,
    required this.equipmentId,
    required this.equipmentName,
    required this.quantity,
    required this.dateRequested,
    required this.borrowDate,
    required this.expectedReturnDate,
    this.actualReturnDate,
    required this.purpose,
    required this.status,
    this.notes,
    required this.createdAt,
    this.updatedAt,
  });

  /// Check if this borrowing is overdue
  bool get isOverdue {
    if (status == BorrowingStatus.returned) {
      return false;
    }
    return DateTime.now().isAfter(expectedReturnDate);
  }

  /// Get days overdue
  int get daysOverdue {
    if (!isOverdue) {
      return 0;
    }
    return DateTime.now().difference(expectedReturnDate).inDays;
  }

  /// Create a copy of this BorrowingRequest with some fields replaced
  BorrowingRequest copyWith({
    String? id,
    String? borrowerId,
    String? borrowerName,
    String? equipmentId,
    String? equipmentName,
    int? quantity,
    DateTime? dateRequested,
    DateTime? borrowDate,
    DateTime? expectedReturnDate,
    DateTime? actualReturnDate,
    String? purpose,
    BorrowingStatus? status,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BorrowingRequest(
      id: id ?? this.id,
      borrowerId: borrowerId ?? this.borrowerId,
      borrowerName: borrowerName ?? this.borrowerName,
      equipmentId: equipmentId ?? this.equipmentId,
      equipmentName: equipmentName ?? this.equipmentName,
      quantity: quantity ?? this.quantity,
      dateRequested: dateRequested ?? this.dateRequested,
      borrowDate: borrowDate ?? this.borrowDate,
      expectedReturnDate: expectedReturnDate ?? this.expectedReturnDate,
      actualReturnDate: actualReturnDate ?? this.actualReturnDate,
      purpose: purpose ?? this.purpose,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// Convert to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'borrowerId': borrowerId,
      'borrowerName': borrowerName,
      'equipmentId': equipmentId,
      'equipmentName': equipmentName,
      'quantity': quantity,
      'dateRequested': dateRequested.toIso8601String(),
      'borrowDate': borrowDate.toIso8601String(),
      'expectedReturnDate': expectedReturnDate.toIso8601String(),
      'actualReturnDate': actualReturnDate?.toIso8601String(),
      'purpose': purpose,
      'status': status.toString(),
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  @override
  String toString() =>
      'BorrowingRequest(id: $id, borrower: $borrowerName, equipment: $equipmentName, status: $status)';
}

/// Borrowing status enum
enum BorrowingStatus {
  pending,
  approved,
  rejected,
  active,
  returned,
  overdue,
  notYetReturned,
}

/// Extension for readable status strings
extension BorrowingStatusExtension on BorrowingStatus {
  String get displayName {
    switch (this) {
      case BorrowingStatus.pending:
        return 'Pending Approval';
      case BorrowingStatus.approved:
        return 'Approved';
      case BorrowingStatus.rejected:
        return 'Rejected';
      case BorrowingStatus.active:
        return 'Borrowed';
      case BorrowingStatus.returned:
        return 'Returned';
      case BorrowingStatus.overdue:
        return 'Overdue';
      case BorrowingStatus.notYetReturned:
        return 'Not Yet Returned';
    }
  }

  /// Get color indicator for status (useful for UI)
  String get colorHex {
    switch (this) {
      case BorrowingStatus.pending:
        return 'FFA500'; // Orange
      case BorrowingStatus.approved:
        return '4CAF50'; // Green
      case BorrowingStatus.rejected:
        return 'F44336'; // Red
      case BorrowingStatus.active:
        return '2196F3'; // Blue
      case BorrowingStatus.returned:
        return '4CAF50'; // Green
      case BorrowingStatus.overdue:
        return 'F44336'; // Red
      case BorrowingStatus.notYetReturned:
        return 'FF9800'; // Deep Orange
    }
  }
}
