# Student Dashboard System - Setup & Usage Guide

## Overview

The Laboratory Equipment Borrowing System now includes a **Student Portal** - a separate, dedicated interface for students to borrow equipment. This operates independently from the Administrator Dashboard, similar to a POS (Point of Sale) system.

---

## 🎯 Key Features

### 1. **Student ID Scan Screen** (Welcome Screen)
- **Purpose**: First contact point for students
- **UI**: Large blue gradient background, centered scan interface
- **Features**:
  - Displays welcome message: "Please Scan Your ID"
  - QR code scanner icon
  - Manual text input for Student ID
  - Demo Student IDs displayed at the bottom
  - Error handling for invalid/inactive IDs
  - Auto-focus on input field for faster scanning

### 2. **Student Dashboard** (Home Screen)
- **Purpose**: Personal hub showing student info and borrowing stats
- **Features**:
  - Personalized greeting (Good Morning/Afternoon/Evening)
  - Student information display (ID, Course, Year Level)
  - Real-time borrowing statistics:
    - **Active**: Currently borrowed equipment
    - **Pending**: Requests awaiting approval
    - **Overdue**: Past return date items
    - **Returned**: Successfully returned equipment
  - Quick action buttons:
    - "Borrow Equipment" → Equipment selection
    - "My Borrowing History" → Records view
  - Student logout button (returns to ID scan)

### 3. **Equipment Selection Screen**
- **Purpose**: Browse and select equipment to borrow
- **Features**:
  - Search by equipment name or ID
  - Filter by category (All, Microcontrollers, Sensors, etc.)
  - Real-time availability display
  - Status badges (Available, Partially Available, etc.)
  - Equipment details:
    - Name, ID, Description
    - Available quantity
    - Location
    - Category tag
  - Quantity selector (1-available amount)
  - Tap to select equipment and choose quantity

### 4. **Borrowing Request Form**
- **Purpose**: Create equipment borrow request
- **Features**:
  - Equipment summary (Read-only)
  - Student information (Read-only, pre-filled)
  - Borrowing details form:
    - Purpose of borrowing (text area)
    - Expected return date (date picker, max 30 days)
    - Info box: "Maximum borrowing period: 30 days"
  - Submit button with loading state
  - Success confirmation dialog
  - Error handling with user-friendly messages

### 5. **Borrowing Records/History Screen**
- **Purpose**: View all student borrowing transactions
- **Features**:
  - Summary statistics (Total, Active, Overdue)
  - Filter by status:
    - All
    - Pending
    - Active
    - Returned
    - Overdue
    - Rejected
  - Borrowing cards showing:
    - Request ID
    - Equipment name
    - Dates (Requested, Borrowed, Return dates)
    - Status badge with color coding
    - Overdue warning (red badge with days overdue)
  - Tap on any record to view full details
  - Sorted by most recent first

---

## 📱 Student Flow

```
Login Screen
    ↓
[Student Mode Button]
    ↓
Student ID Scan Screen
    ↓ (Scan/Enter ID: 2026-00101)
Student Dashboard
    ├─→ "Borrow Equipment"
    │   ↓
    │   Equipment Selection
    │   ↓
    │   Borrowing Request Form
    │   ↓
    │   Success Confirmation
    │   ↓
    │   Back to Dashboard
    │
    └─→ "My Borrowing History"
        ↓
        Records Screen
        ↓
        Tap record for details
```

---

## 🔐 Authentication

### Demo Student IDs

All of these are active and ready to use:

```
2026-00101  - Juan Dela Cruz
2026-00102  - Maria Santos
2026-00103  - Jose Garcia
2026-00104  - Ana Rodriguez
2026-00105  - Carlos Mendoza
```

### Credentials Used

- **Method**: ID-based authentication (no password required for MVP)
- **Storage**: In-memory via `StudentService` singleton
- **Validation**: Checks if student ID exists in database and is active

---

## 🏗️ Technical Architecture

### Models

#### `Student` Model (`lib/models/student.dart`)
```dart
class Student {
  final String id;              // Student ID (2026-00101)
  final String name;
  final String course;
  final int yearLevel;
  final String email;
  final String phone;
  final bool isActive;
  final DateTime enrollmentDate;
  
  // Methods: copyWith(), toJson(), initials, displayId, formattedEnrollmentDate
}
```

### Services

#### `StudentService` Singleton (`lib/services/student_service.dart`)
- **Purpose**: Manages student authentication and data
- **Key Methods**:
  - `authenticateStudent(String id)` - Validates student ID
  - `getCurrentStudent()` - Get logged-in student
  - `getStudentById(String id)` - Fetch specific student
  - `logoutStudent()` - End session
  - `searchStudent(String query)` - Search by name/email
  - `getActiveStudents()` - Get all active students
  - CRUD: `addStudent()`, `updateStudent()`, `deactivateStudent()`, `deleteStudent()`

### Screens

| File | Purpose | Key Components |
|------|---------|-----------------|
| `student_id_scan_screen.dart` | Welcome/Login | ID input, scan prompt, demo IDs |
| `student_dashboard_screen.dart` | Home | Greeting, stats, quick actions |
| `student_equipment_selection_screen.dart` | Browse | Search, filter, select equipment |
| `student_borrowing_request_screen.dart` | Form | Details, date picker, submit |
| `student_records_screen.dart` | History | Status filter, stats, details |

### Routing

The main app router (`_AppRouterState` in `main.dart`) handles:

```dart
// Student mode routes
/student-scan              → StudentIdScanScreen
/student-dashboard         → StudentDashboardScreen
/student-equipment-selection → StudentEquipmentSelectionScreen
/student-borrowing-form    → StudentBorrowingRequestScreen
/student-records           → StudentRecordsScreen
```

**Route Transitions**:
```
_isStudentMode = true, _currentStudent = null
    ↓ /student-scan
_isStudentMode = true, _currentStudent = Student
    ↓ /student-dashboard
    ├─ /student-equipment-selection
    │  └─ /student-borrowing-form
    └─ /student-records
```

---

## 📊 Data Integration

### With Existing Services

**StudentService** ↔️ **BorrowingService**:
- Student submits request → Creates `BorrowingRequest`
- Status: `BorrowingStatus.pending`
- Equipment quantity reduced in `EquipmentService`
- Request records saved for admin approval

**Sample Flow**:
1. Student (ID: 2026-00101) selects Arduino Uno (quantity: 2)
2. Enters purpose: "Capstone Project"
3. Selects return date: Sep 05, 2026
4. System creates:
   ```dart
   BorrowingRequest(
     id: 'BR1725034400123',
     borrowerId: '2026-00101',
     borrowerName: 'Juan Dela Cruz',
     equipmentId: 'EQ001',
     equipmentName: 'Arduino Uno',
     quantity: 2,
     dateRequested: DateTime.now(),
     borrowDate: DateTime.now(),
     expectedReturnDate: DateTime(2026, 9, 5),
     purpose: 'Capstone Project',
     status: BorrowingStatus.pending,
   )
   ```

### Sample Data

**5 Demo Students** in `SampleData.students`:
- Each with matching ID in borrowing requests
- Enrollment dates, courses, contact info
- Used for testing student workflows

---

## 🚀 Getting Started

### Running the App

```bash
flutter run
```

### Testing Student Mode

1. **Start App** → See Login Screen
2. **Click** "STUDENT MODE" button (blue outline button)
3. **Scan/Enter** Student ID: `2026-00101`
4. **Welcome!** You're now on Student Dashboard
5. **Browse** → Click "Borrow Equipment"
6. **Search** → Type "Arduino" or browse categories
7. **Select** → Choose quantity (e.g., 2)
8. **Fill Form** → Enter purpose, pick return date
9. **Submit** → See success message
10. **History** → Click "My Borrowing History" to see request

---

## 🔄 Workflow Recorded & Tracked

Every student action is recorded:

✅ **ID Scan** → StudentService logs authentication
✅ **Equipment Selection** → App tracks which items viewed
✅ **Borrowing Request** → BorrowingService creates transaction record
✅ **Return Process** → Records actual return date
✅ **History View** → All transactions retrievable

**Admin Dashboard** can see:
- All student borrowing requests (Borrowing Screen)
- Approve/Reject pending requests
- Track active borrowings and overdue items
- View complete transaction history (Records Screen)

---

## 🎨 UI/UX Features

### Color Scheme
- **Primary Blue**: `#2196F3` (Buttons, headers, highlights)
- **Gradient**: Blue → Dark Blue (ID scan screen)
- **Status Colors**:
  - Green: Available/Returned
  - Orange: Partially Available/Pending
  - Red: Unavailable/Overdue
  - Teal: Returned
  - Gray: Maintenance

### Responsive Design
- Adapts to mobile, tablet sizes
- Single-column layout for phones
- Touch-friendly buttons (48px min height)
- Readable text sizes (14-20pt)

### Accessibility
- Clear error messages
- Loading states with spinners
- Confirmation dialogs for actions
- Empty state illustrations
- Informational tooltips

---

## 🔧 Configuration & Customization

### Change Demo Student IDs

Edit `lib/data/sample_data.dart`:
```dart
static List<Student> students = [
  Student(
    id: '2026-00101',  // ← Change this
    name: 'Juan Dela Cruz',
    // ...
  ),
];
```

### Adjust Maximum Borrow Period

Edit `student_borrowing_request_screen.dart`:
```dart
firstDate: DateTime.now().add(const Duration(days: 1)),
lastDate: DateTime.now().add(const Duration(days: 30)),  // ← Change to desired days
```

### Customize Student Dashboard Greeting

Edit `student_dashboard_screen.dart`:
```dart
String _getGreeting() {
  final hour = DateTime.now().hour;
  if (hour < 12) return 'Good Morning';
  // ← Customize messages here
}
```

---

## 📝 Next Steps & Future Enhancements

### Phase 2 (Future Improvements)
- [ ] QR Code Scanner integration (camera access)
- [ ] RFID integration
- [ ] Push notifications for request status
- [ ] Equipment images/photos
- [ ] Student profile editing
- [ ] Favorite/bookmark equipment
- [ ] Equipment reviews/ratings

### Phase 3 (Backend Integration)
- [ ] Connect to REST API
- [ ] Database persistence (SQLite/Firebase)
- [ ] Real student enrollment system
- [ ] Authentication with student accounts
- [ ] Email notifications
- [ ] PDF receipt generation

### Phase 4 (Advanced Features)
- [ ] Waiver/Agreement signing
- [ ] Late fee calculation
- [ ] Equipment reservation
- [ ] Bulk borrowing requests
- [ ] Analytics dashboard
- [ ] Mobile app for iOS/Android release

---

## 🐛 Troubleshooting

### Issue: Invalid Student ID error
**Solution**: Verify ID exists in SampleData.students and isActive = true

### Issue: Equipment not showing
**Solution**: Check equipment status is `available` or `partiallyAvailable`

### Issue: Can't submit request
**Solution**: Ensure purpose is filled and return date is selected

### Issue: Records not showing
**Solution**: Logout and log back in, or check BorrowingService has matching borrowerId

---

## 📚 File Structure

```
lib/
├── models/
│   ├── student.dart               ← Student data model
│   └── ... (other models)
├── services/
│   ├── student_service.dart       ← Student auth & management
│   └── ... (other services)
├── screens/
│   ├── student_id_scan_screen.dart
│   ├── student_dashboard_screen.dart
│   ├── student_equipment_selection_screen.dart
│   ├── student_borrowing_request_screen.dart
│   ├── student_records_screen.dart
│   └── ... (admin screens)
├── main.dart                       ← Student mode routing added
└── ...
```

---

## 📖 Documentation References

- [Flutter Documentation](https://flutter.dev/docs)
- [Material Design 3](https://m3.material.io/)
- Project's [README.md](README.md)

---

**Last Updated**: 2026-08-29
**System Version**: 1.0 MVP
**Status**: ✅ Complete & Functional
