import 'package:capstone_proj/models/borrowing_request.dart';
import 'package:capstone_proj/data/sample_data.dart';

/// Service for managing borrowing operations
class BorrowingService {
  static final BorrowingService _instance = BorrowingService._internal();

  late List<BorrowingRequest> _borrowings;

  factory BorrowingService() {
    return _instance;
  }

  BorrowingService._internal() {
    _borrowings = List.from(SampleData.borrowingRequests);
  }

  /// Get all borrowing requests
  List<BorrowingRequest> getAllBorrowings() {
    return List.unmodifiable(_borrowings);
  }

  /// Get borrowings by status
  List<BorrowingRequest> getBorrowingsByStatus(BorrowingStatus status) {
    return _borrowings.where((b) => b.status == status).toList();
  }

  /// Get pending requests
  List<BorrowingRequest> getPendingRequests() {
    return getBorrowingsByStatus(BorrowingStatus.pending);
  }

  /// Get active borrowings
  List<BorrowingRequest> getActiveBorrowings() {
    return _borrowings
        .where(
          (b) =>
              b.status == BorrowingStatus.active ||
              b.status == BorrowingStatus.notYetReturned,
        )
        .toList();
  }

  /// Get overdue borrowings
  List<BorrowingRequest> getOverdueBorrowings() {
    return _borrowings.where((b) => b.isOverdue).toList();
  }

  /// Get returned borrowings
  List<BorrowingRequest> getReturnedBorrowings() {
    return getBorrowingsByStatus(BorrowingStatus.returned);
  }

  /// Search borrowing by ID
  BorrowingRequest? getBorrowingById(String id) {
    try {
      return _borrowings.firstWhere((b) => b.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get borrowing history for a specific borrower
  List<BorrowingRequest> getBorrowingsByBorrower(String borrowerId) {
    return _borrowings.where((b) => b.borrowerId == borrowerId).toList();
  }

  /// Add new borrowing request
  Future<bool> createBorrowingRequest(BorrowingRequest request) async {
    await Future.delayed(const Duration(milliseconds: 500));

    // Check if ID already exists
    if (_borrowings.any((b) => b.id == request.id)) {
      return false;
    }

    _borrowings.add(request);
    return true;
  }

  /// Approve borrowing request
  Future<bool> approveBorrowing(String borrowingId) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final index = _borrowings.indexWhere((b) => b.id == borrowingId);
    if (index == -1) {
      return false;
    }

    final borrowing = _borrowings[index];
    _borrowings[index] = borrowing.copyWith(
      status: BorrowingStatus.active,
      updatedAt: DateTime.now(),
    );

    return true;
  }

  /// Reject borrowing request
  Future<bool> rejectBorrowing(String borrowingId, {String? reason}) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final index = _borrowings.indexWhere((b) => b.id == borrowingId);
    if (index == -1) {
      return false;
    }

    final borrowing = _borrowings[index];
    _borrowings[index] = borrowing.copyWith(
      status: BorrowingStatus.rejected,
      notes: reason,
      updatedAt: DateTime.now(),
    );

    return true;
  }

  /// Process return of borrowed equipment
  Future<bool> processBorrowingReturn(
    String borrowingId, {
    required DateTime returnDate,
    String? notes,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final index = _borrowings.indexWhere((b) => b.id == borrowingId);
    if (index == -1) {
      return false;
    }

    final borrowing = _borrowings[index];
    _borrowings[index] = borrowing.copyWith(
      status: BorrowingStatus.returned,
      actualReturnDate: returnDate,
      notes: notes,
      updatedAt: DateTime.now(),
    );

    return true;
  }

  /// Mark borrowing as overdue
  Future<bool> markAsOverdue(String borrowingId) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final index = _borrowings.indexWhere((b) => b.id == borrowingId);
    if (index == -1) {
      return false;
    }

    final borrowing = _borrowings[index];
    if (borrowing.status == BorrowingStatus.returned) {
      return false;
    }

    _borrowings[index] = borrowing.copyWith(
      status: BorrowingStatus.overdue,
      updatedAt: DateTime.now(),
    );

    return true;
  }

  /// Get borrowing statistics
  Map<String, int> getBorrowingStats() {
    return {
      'pending': getPendingRequests().length,
      'active': getActiveBorrowings().length,
      'returned': getReturnedBorrowings().length,
      'overdue': getOverdueBorrowings().length,
    };
  }

  /// Get borrowing history for reports
  List<BorrowingRequest> getBorrowingHistory({
    DateTime? startDate,
    DateTime? endDate,
    String? borrowerId,
    String? equipmentId,
  }) {
    var results = List<BorrowingRequest>.from(_borrowings);

    if (startDate != null) {
      results = results.where((b) => b.borrowDate.isAfter(startDate)).toList();
    }

    if (endDate != null) {
      results = results.where((b) => b.borrowDate.isBefore(endDate)).toList();
    }

    if (borrowerId != null && borrowerId.isNotEmpty) {
      results = results.where((b) => b.borrowerId == borrowerId).toList();
    }

    if (equipmentId != null && equipmentId.isNotEmpty) {
      results = results.where((b) => b.equipmentId == equipmentId).toList();
    }

    return results;
  }
}
