import 'package:flutter/material.dart';
import 'package:capstone_proj/models/student.dart';
import 'package:capstone_proj/models/equipment.dart';
import 'package:capstone_proj/models/borrowing_request.dart';
import 'package:capstone_proj/services/borrowing_service.dart';
import 'package:intl/intl.dart';

class StudentBorrowingRequestScreen extends StatefulWidget {
  final Student student;
  final Equipment equipment;
  final int quantity;
  final Function() onRequestSubmitted;
  final Function() onBack;

  const StudentBorrowingRequestScreen({
    Key? key,
    required this.student,
    required this.equipment,
    required this.quantity,
    required this.onRequestSubmitted,
    required this.onBack,
  }) : super(key: key);

  @override
  State<StudentBorrowingRequestScreen> createState() =>
      _StudentBorrowingRequestScreenState();
}

class _StudentBorrowingRequestScreenState
    extends State<StudentBorrowingRequestScreen> {
  late BorrowingService _borrowingService;
  final TextEditingController _purposeController = TextEditingController();
  DateTime? _expectedReturnDate;
  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _borrowingService = BorrowingService();
    _expectedReturnDate = DateTime.now().add(const Duration(days: 3));
  }

  @override
  void dispose() {
    _purposeController.dispose();
    super.dispose();
  }

  Future<void> _selectReturnDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _expectedReturnDate ?? DateTime.now(),
      firstDate: DateTime.now().add(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );

    if (picked != null) {
      setState(() {
        _expectedReturnDate = picked;
      });
    }
  }

  Future<void> _submitBorrowingRequest() async {
    if (_purposeController.text.trim().isEmpty) {
      setState(() {
        _errorMessage = 'Please provide a purpose for borrowing';
      });
      return;
    }

    if (_expectedReturnDate == null) {
      setState(() {
        _errorMessage = 'Please select an expected return date';
      });
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      final borrowingRequest = BorrowingRequest(
        id: 'BR${DateTime.now().millisecondsSinceEpoch}',
        borrowerId: widget.student.id,
        borrowerName: widget.student.name,
        equipmentId: widget.equipment.id,
        equipmentName: widget.equipment.name,
        quantity: widget.quantity,
        dateRequested: DateTime.now(),
        borrowDate: DateTime.now(),
        expectedReturnDate: _expectedReturnDate!,
        purpose: _purposeController.text.trim(),
        status: BorrowingStatus.pending,
        createdAt: DateTime.now(),
      );

      await _borrowingService.createBorrowingRequest(borrowingRequest);

      if (!mounted) return;

      // Show success dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: const Text('Success!'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 48),
              SizedBox(height: 16),
              Text(
                'Your borrowing request has been submitted successfully!',
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              Text(
                'It will be reviewed by the laboratory staff.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                widget.onRequestSubmitted();
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } catch (e) {
      setState(() {
        _errorMessage = 'Error submitting request: $e';
        _isSubmitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        widget.onBack();
        return Future.value(false);
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Borrowing Request'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: widget.onBack,
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Equipment Summary
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Equipment Details',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(
                            Icons.card_giftcard,
                            color: const Color(0xFF2196F3),
                            size: 32,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.equipment.name,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'ID: ${widget.equipment.id}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.blue[50],
                              border: Border.all(
                                color: const Color(0xFF2196F3),
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'Qty: ${widget.quantity}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2196F3),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Student Information (Read-only)
              const Text(
                'Student Information',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _buildReadOnlyField(
                label: 'Name',
                value: widget.student.name,
                icon: Icons.person,
              ),
              const SizedBox(height: 12),
              _buildReadOnlyField(
                label: 'Student ID',
                value: widget.student.displayId,
                icon: Icons.badge,
              ),
              const SizedBox(height: 12),
              _buildReadOnlyField(
                label: 'Course',
                value: widget.student.course,
                icon: Icons.school,
              ),
              const SizedBox(height: 20),

              // Borrowing Details Form
              const Text(
                'Borrowing Details',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              // Purpose Field
              TextField(
                controller: _purposeController,
                enabled: !_isSubmitting,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Purpose of Borrowing *',
                  hintText: 'e.g., Capstone project, Lab experiment, etc.',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  contentPadding: const EdgeInsets.all(12),
                ),
              ),
              const SizedBox(height: 16),

              // Expected Return Date
              const Text(
                'Expected Return Date *',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: _isSubmitting ? null : _selectReturnDate,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[300]!, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        color: const Color(0xFF2196F3),
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _expectedReturnDate != null
                              ? DateFormat('MMM dd, yyyy')
                                    .format(_expectedReturnDate!)
                              : 'Select date',
                          style: TextStyle(
                            fontSize: 14,
                            color: _expectedReturnDate != null
                                ? Colors.black
                                : Colors.grey[600],
                          ),
                        ),
                      ),
                      if (_expectedReturnDate != null)
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _expectedReturnDate = null;
                            });
                          },
                          child: Icon(
                            Icons.close,
                            size: 18,
                            color: Colors.grey[400],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Note about borrowing duration
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  border: Border.all(color: Colors.blue[200]!, width: 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info, color: Colors.blue[700], size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Maximum borrowing period: 30 days',
                        style: TextStyle(fontSize: 12, color: Colors.blue[700]),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Error Message
              if (_errorMessage != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red[50],
                    border: Border.all(color: Colors.red, width: 1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: Colors.red,
                        size: 18,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          _errorMessage!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 24),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _isSubmitting ? null : _submitBorrowingRequest,
                  icon: _isSubmitting
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white.withOpacity(0.8),
                            ),
                          ),
                        )
                      : const Icon(Icons.check),
                  label: Text(
                    _isSubmitting ? 'Submitting...' : 'Submit Request',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2196F3),
                    disabledBackgroundColor: Colors.grey[300],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReadOnlyField({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        border: Border.all(color: Colors.grey[300]!, width: 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF2196F3), size: 20),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
