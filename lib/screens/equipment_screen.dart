import 'package:flutter/material.dart';
import 'package:capstone_proj/services/equipment_service.dart';
import 'package:capstone_proj/widgets/equipment_card.dart';
import 'package:capstone_proj/widgets/app_drawer.dart';

/// Equipment management screen
class EquipmentScreen extends StatefulWidget {
  final Function(String)? onNavigate;
  final VoidCallback? onLogout;

  const EquipmentScreen({Key? key, this.onNavigate, this.onLogout})
    : super(key: key);

  @override
  State<EquipmentScreen> createState() => _EquipmentScreenState();
}

class _EquipmentScreenState extends State<EquipmentScreen> {
  late EquipmentService _equipmentService;
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _equipmentService = EquipmentService();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Equipment Management'),
        backgroundColor: const Color(0xFF2196F3),
      ),
      drawer: AppDrawer(
        currentRoute: '/equipment',
        onNavigate: (route) => widget.onNavigate?.call(route),
        onLogout: () => widget.onLogout?.call(),
      ),
      body: Column(
        children: [
          // Search and Filter
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() {});
                  },
                  decoration: InputDecoration(
                    hintText: 'Search equipment by name or ID',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Add equipment dialog
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Add equipment feature coming soon'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add New Equipment'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Equipment List
          Expanded(
            child: ListView(
              children: _equipmentService
                  .searchEquipment(_searchController.text)
                  .map(
                    (equipment) => EquipmentCard(
                      equipment: equipment,
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Viewing ${equipment.name}')),
                        );
                      },
                      onEdit: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Edit ${equipment.name} coming soon'),
                          ),
                        );
                      },
                      onDelete: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Delete ${equipment.name} coming soon',
                            ),
                          ),
                        );
                      },
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
