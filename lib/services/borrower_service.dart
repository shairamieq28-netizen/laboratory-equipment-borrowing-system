import 'package:capstone_proj/models/borrower.dart';
import 'package:capstone_proj/data/sample_data.dart';

/// Service for managing borrower (student) information
class BorrowerService {
  static final BorrowerService _instance = BorrowerService._internal();

  late List<Borrower> _borrowers;

  factory BorrowerService() {
    return _instance;
  }

  BorrowerService._internal() {
    _borrowers = List.from(SampleData.borrowers);
  }

  /// Get all borrowers
  List<Borrower> getAllBorrowers() {
    return List.unmodifiable(_borrowers);
  }

  /// Get borrower by ID
  Borrower? getBorrowerById(String id) {
    try {
      return _borrowers.firstWhere((b) => b.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Search borrower by name or ID
  List<Borrower> searchBorrower(String query) {
    if (query.isEmpty) {
      return getAllBorrowers();
    }

    final lowerQuery = query.toLowerCase();
    return _borrowers
        .where(
          (b) =>
              b.name.toLowerCase().contains(lowerQuery) ||
              b.id.toLowerCase().contains(lowerQuery),
        )
        .toList();
  }

  /// Add new borrower
  Future<bool> addBorrower(Borrower borrower) async {
    await Future.delayed(const Duration(milliseconds: 500));

    // Check if borrower ID already exists
    if (_borrowers.any((b) => b.id == borrower.id)) {
      return false;
    }

    _borrowers.add(borrower);
    return true;
  }

  /// Update borrower information
  Future<bool> updateBorrower(Borrower borrower) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final index = _borrowers.indexWhere((b) => b.id == borrower.id);
    if (index == -1) {
      return false;
    }

    _borrowers[index] = borrower.copyWith(updatedAt: DateTime.now());
    return true;
  }

  /// Deactivate borrower
  Future<bool> deactivateBorrower(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final borrower = getBorrowerById(id);
    if (borrower == null) {
      return false;
    }

    await updateBorrower(borrower.copyWith(isActive: false));
    return true;
  }

  /// Delete borrower
  Future<bool> deleteBorrower(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final index = _borrowers.indexWhere((b) => b.id == id);
    if (index == -1) {
      return false;
    }

    _borrowers.removeAt(index);
    return true;
  }

  /// Get total number of borrowers
  int getTotalBorrowers() {
    return _borrowers.length;
  }

  /// Get active borrowers
  List<Borrower> getActiveBorrowers() {
    return _borrowers.where((b) => b.isActive).toList();
  }
}
