/// Equipment model for laboratory equipment management
class Equipment {
  final String id;
  final String name;
  final String category;
  final String description;
  final int totalQuantity;
  final int availableQuantity;
  final int borrowedQuantity;
  final String location;
  final EquipmentStatus status;
  final EquipmentCondition condition;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Equipment({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.totalQuantity,
    required this.availableQuantity,
    required this.borrowedQuantity,
    required this.location,
    required this.status,
    required this.condition,
    required this.createdAt,
    this.updatedAt,
  });

  /// Create a copy of this Equipment with some fields replaced
  Equipment copyWith({
    String? id,
    String? name,
    String? category,
    String? description,
    int? totalQuantity,
    int? availableQuantity,
    int? borrowedQuantity,
    String? location,
    EquipmentStatus? status,
    EquipmentCondition? condition,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Equipment(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      description: description ?? this.description,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      availableQuantity: availableQuantity ?? this.availableQuantity,
      borrowedQuantity: borrowedQuantity ?? this.borrowedQuantity,
      location: location ?? this.location,
      status: status ?? this.status,
      condition: condition ?? this.condition,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// Convert to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'description': description,
      'totalQuantity': totalQuantity,
      'availableQuantity': availableQuantity,
      'borrowedQuantity': borrowedQuantity,
      'location': location,
      'status': status.toString(),
      'condition': condition.toString(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  @override
  String toString() =>
      'Equipment(id: $id, name: $name, available: $availableQuantity)';
}

/// Equipment status enum
enum EquipmentStatus {
  available,
  borrowed,
  partiallyAvailable,
  unavailable,
  maintenance,
}

/// Equipment condition enum
enum EquipmentCondition { good, fair, damaged, forMaintenance }

/// Extension for readable status strings
extension EquipmentStatusExtension on EquipmentStatus {
  String get displayName {
    switch (this) {
      case EquipmentStatus.available:
        return 'Available';
      case EquipmentStatus.borrowed:
        return 'Borrowed';
      case EquipmentStatus.partiallyAvailable:
        return 'Partially Available';
      case EquipmentStatus.unavailable:
        return 'Unavailable';
      case EquipmentStatus.maintenance:
        return 'Maintenance';
    }
  }
}

/// Extension for readable condition strings
extension EquipmentConditionExtension on EquipmentCondition {
  String get displayName {
    switch (this) {
      case EquipmentCondition.good:
        return 'Good';
      case EquipmentCondition.fair:
        return 'Fair';
      case EquipmentCondition.damaged:
        return 'Damaged';
      case EquipmentCondition.forMaintenance:
        return 'For Maintenance';
    }
  }
}
