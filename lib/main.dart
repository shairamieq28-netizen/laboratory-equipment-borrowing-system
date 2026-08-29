import 'package:flutter/material.dart';
import 'package:capstone_proj/screens/login_screen.dart';
import 'package:capstone_proj/screens/dashboard_screen.dart';
import 'package:capstone_proj/screens/equipment_screen.dart';
import 'package:capstone_proj/screens/borrowing_screen.dart';
import 'package:capstone_proj/screens/active_borrowings_screen.dart';
import 'package:capstone_proj/screens/records_screen.dart';
import 'package:capstone_proj/screens/student_id_scan_screen.dart';
import 'package:capstone_proj/screens/student_dashboard_screen.dart';
import 'package:capstone_proj/screens/student_equipment_selection_screen.dart';
import 'package:capstone_proj/screens/student_borrowing_request_screen.dart';
import 'package:capstone_proj/screens/student_records_screen.dart';
import 'package:capstone_proj/services/auth_service.dart';
import 'package:capstone_proj/services/student_service.dart';
import 'package:capstone_proj/models/student.dart';
import 'package:capstone_proj/models/equipment.dart';
import 'package:capstone_proj/widgets/app_drawer.dart';

void main() {
  runApp(const LaboratoryEquipmentApp());
}

class LaboratoryEquipmentApp extends StatelessWidget {
  const LaboratoryEquipmentApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Laboratory Equipment Borrowing System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF2196F3),
        scaffoldBackgroundColor: Colors.grey[50],
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2196F3),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF2196F3), width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2196F3),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
        ),
        cardTheme: CardThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
      ),
      home: const _AppRouter(),
    );
  }
}

/// Main app router that handles navigation between screens
class _AppRouter extends StatefulWidget {
  const _AppRouter({Key? key}) : super(key: key);

  @override
  State<_AppRouter> createState() => _AppRouterState();
}

class _AppRouterState extends State<_AppRouter> {
  late AuthService _authService;
  late StudentService _studentService;
  bool _isLoggedIn = false;
  bool _isStudentMode = false;
  Student? _currentStudent;
  Equipment? _selectedEquipment;
  int _selectedQuantity = 0;
  String _currentRoute = '/login';

  @override
  void initState() {
    super.initState();
    _authService = AuthService();
    _studentService = StudentService();
    _isLoggedIn = _authService.isLoggedIn;
  }

  void _handleNavigation(String route) {
    setState(() {
      _currentRoute = route;
    });
  }

  void _handleLogout() {
    if (_isStudentMode) {
      _studentService.logoutStudent();
    } else {
      _authService.logout();
    }
    setState(() {
      _isLoggedIn = false;
      _isStudentMode = false;
      _currentStudent = null;
      _currentRoute = '/login';
    });
  }

  void _handleStudentMode() {
    setState(() {
      _isStudentMode = true;
      _currentRoute = '/student-scan';
    });
  }

  void _handleStudentAuthenticated(String studentId) {
    final student = _studentService.getStudentById(studentId);
    if (student != null) {
      setState(() {
        _currentStudent = student;
        _isStudentMode = true;
        _currentRoute = '/student-dashboard';
      });
    }
  }

  void _handleEquipmentSelected(Equipment equipment, int quantity) {
    setState(() {
      _selectedEquipment = equipment;
      _selectedQuantity = quantity;
      _currentRoute = '/student-borrowing-form';
    });
  }

  void _handleBorrowingSubmitted() {
    setState(() {
      _selectedEquipment = null;
      _selectedQuantity = 0;
      _currentRoute = '/student-dashboard';
    });
  }

  void _handleStudentNavigate(String route) {
    if (route == '/student-borrow') {
      setState(() {
        _currentRoute = '/student-equipment-selection';
      });
    } else if (route == '/student-records') {
      setState(() {
        _currentRoute = '/student-records';
      });
    } else if (route == '/student-dashboard') {
      setState(() {
        _currentRoute = '/student-dashboard';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Student mode - ID scan screen
    if (_isStudentMode && _currentStudent == null) {
      return StudentIdScanScreen(
        onStudentIdScanned: _handleStudentAuthenticated,
      );
    }

    if (!_isLoggedIn && !_isStudentMode) {
      return LoginScreen(
        onLoginSuccess: (success) {
          if (success) {
            setState(() {
              _isLoggedIn = true;
              _currentRoute = '/dashboard';
            });
          }
        },
        onStudentMode: _handleStudentMode,
      );
    }

    // Student mode - dashboard and related screens
    if (_isStudentMode && _currentStudent != null) {
      return _buildStudentScreenByRoute(_currentRoute);
    }

    // Admin mode - route to appropriate screen
    return _buildScreenByRoute(_currentRoute);
  }

  Widget _buildStudentScreenByRoute(String route) {
    switch (route) {
      case '/student-dashboard':
        return StudentDashboardScreen(
          student: _currentStudent!,
          onNavigate: _handleStudentNavigate,
          onLogout: _handleLogout,
        );
      case '/student-equipment-selection':
        return StudentEquipmentSelectionScreen(
          student: _currentStudent!,
          onEquipmentSelected: _handleEquipmentSelected,
          onBack: () {
            setState(() {
              _currentRoute = '/student-dashboard';
            });
          },
        );
      case '/student-borrowing-form':
        return StudentBorrowingRequestScreen(
          student: _currentStudent!,
          equipment: _selectedEquipment!,
          quantity: _selectedQuantity,
          onRequestSubmitted: _handleBorrowingSubmitted,
          onBack: () {
            setState(() {
              _selectedEquipment = null;
              _currentRoute = '/student-equipment-selection';
            });
          },
        );
      case '/student-records':
        return StudentRecordsScreen(
          student: _currentStudent!,
          onBack: () {
            setState(() {
              _currentRoute = '/student-dashboard';
            });
          },
        );
      default:
        return StudentDashboardScreen(
          student: _currentStudent!,
          onNavigate: _handleStudentNavigate,
          onLogout: _handleLogout,
        );
    }
  }

  Widget _buildScreenByRoute(String route) {
    switch (route) {
      case '/dashboard':
        return DashboardScreen(
          onNavigate: _handleNavigation,
          onLogout: _handleLogout,
        );
      case '/equipment':
        return EquipmentScreen(
          onNavigate: _handleNavigation,
          onLogout: _handleLogout,
        );
      case '/borrowing':
        return BorrowingScreen(
          onNavigate: _handleNavigation,
          onLogout: _handleLogout,
        );
      case '/active-borrowings':
        return ActiveBorrowingsScreen(
          onNavigate: _handleNavigation,
          onLogout: _handleLogout,
        );
      case '/records':
        return RecordsScreen(
          onNavigate: _handleNavigation,
          onLogout: _handleLogout,
        );
      case '/users':
        return _buildPlaceholderScreen('Users Management');
      case '/settings':
        return _buildPlaceholderScreen('Settings');
      case '/faq':
        return _buildPlaceholderScreen('FAQ & Help');
      default:
        return DashboardScreen(
          onNavigate: _handleNavigation,
          onLogout: _handleLogout,
        );
    }
  }

  Widget _buildPlaceholderScreen(String title) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFF2196F3),
      ),
      drawer: AppDrawer(
        currentRoute: _currentRoute,
        onNavigate: _handleNavigation,
        onLogout: _handleLogout,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.construction, size: 64, color: Colors.grey[300]),
            const SizedBox(height: 16),
            Text(
              '$title - Coming Soon',
              style: Theme.of(context).textTheme.bodyLarge
                  ?.copyWith(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
