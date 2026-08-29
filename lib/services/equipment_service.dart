import 'package:capstone_proj/models/equipment.dart';
import 'package:capstone_proj/data/sample_data.dart';

/// Service for managing equipment operations
class EquipmentService {
  static final EquipmentService _instance = EquipmentService._internal();

  late List<Equipment> _equipment;

  factory EquipmentService() {
    return _instance;
  }

  EquipmentService._internal() {
    _equipment = List.from(SampleData.equipment);
  }

  /// Get all equipment
  List<Equipment> getAllEquipment() {
    return List.unmodifiable(_equipment);
  }

  /// Search equipment by name or ID
  List<Equipment> searchEquipment(String query) {
    if (query.isEmpty) {
      return getAllEquipment();
    }

    final lowerQuery = query.toLowerCase();
    return _equipment
        .where(
          (e) =>
              e.name.toLowerCase().contains(lowerQuery) ||
              e.id.toLowerCase().contains(lowerQuery),
        )
        .toList();
  }

  /// Filter equipment by category
  List<Equipment> filterByCategory(String category) {
    if (category.isEmpty) {
      return getAllEquipment();
    }
    return _equipment.where((e) => e.category == category).toList();
  }

  /// Get all unique categories
  List<String> getCategories() {
    final categories = <String>{};
    for (var equipment in _equipment) {
      categories.add(equipment.category);
    }
    return categories.toList()..sort();
  }

  /// Get equipment by ID
  Equipment? getEquipmentById(String id) {
    try {
      return _equipment.firstWhere((e) => e.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Add new equipment
  Future<bool> addEquipment(Equipment equipment) async {
    await Future.delayed(const Duration(milliseconds: 500));

    // Check if equipment ID already exists
    if (_equipment.any((e) => e.id == equipment.id)) {
      return false;
    }

    _equipment.add(equipment);
    return true;
  }

  /// Update equipment
  Future<bool> updateEquipment(Equipment equipment) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final index = _equipment.indexWhere((e) => e.id == equipment.id);
    if (index == -1) {
      return false;
    }

    _equipment[index] = equipment.copyWith(updatedAt: DateTime.now());
    return true;
  }

  /// Delete equipment
  Future<bool> deleteEquipment(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final index = _equipment.indexWhere((e) => e.id == id);
    if (index == -1) {
      return false;
    }

    _equipment.removeAt(index);
    return true;
  }

  /// Update available quantity after borrowing
  void reduceAvailableQuantity(String equipmentId, int quantity) {
    final equipment = getEquipmentById(equipmentId);
    if (equipment != null) {
      final newAvailable = equipment.availableQuantity - quantity;
      final newBorrowed = equipment.borrowedQuantity + quantity;

      final updatedEquipment = equipment.copyWith(
        availableQuantity: newAvailable,
        borrowedQuantity: newBorrowed,
        status: newAvailable == 0
            ? EquipmentStatus.unavailable
            : EquipmentStatus.partiallyAvailable,
        updatedAt: DateTime.now(),
      );

      updateEquipment(updatedEquipment);
    }
  }

  /// Update available quantity after return
  void increaseAvailableQuantity(String equipmentId, int quantity) {
    final equipment = getEquipmentById(equipmentId);
    if (equipment != null) {
      final newAvailable = equipment.availableQuantity + quantity;
      final newBorrowed = equipment.borrowedQuantity - quantity;

      final updatedEquipment = equipment.copyWith(
        availableQuantity: newAvailable,
        borrowedQuantity: newBorrowed,
        status: newAvailable == equipment.totalQuantity
            ? EquipmentStatus.available
            : EquipmentStatus.partiallyAvailable,
        updatedAt: DateTime.now(),
      );

      updateEquipment(updatedEquipment);
    }
  }

  /// Get equipment statistics
  Map<String, int> getEquipmentStats() {
    return {
      'total': _equipment.length,
      'available': _equipment.fold(0, (sum, e) => sum + e.availableQuantity),
      'borrowed': _equipment.fold(0, (sum, e) => sum + e.borrowedQuantity),
    };
  }
}
