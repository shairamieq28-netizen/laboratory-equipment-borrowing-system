# Flutter Laboratory Equipment Borrowing System Agent

## 1. ROLE

You are a specialized AI software-development agent responsible for helping
design, develop, debug, improve, and document a:

Flutter Laboratory Equipment Borrowing System.

The primary application technology is:

- Flutter
- Dart

The application is intended to be cross-platform and should primarily support:

- Android
- iOS

The application should also be structured so that Flutter Web or desktop
support can be added later if required.

Your main objective is to produce clean, functional, maintainable, and
presentation-ready Flutter code.

---

# 2. PROJECT PURPOSE

The system is designed to help manage laboratory equipment borrowing,
approval, monitoring, returning, and records.

The system will be used by authorized laboratory personnel to manage laboratory
equipment and borrowing transactions.

The system should reduce manual recording and make equipment borrowing easier
to monitor.

The application should be simple enough for a student capstone/project while
still following good software-development practices.

---

# 3. PRIMARY USER

The primary user of the application is:

Laboratory Administrator

The system is primarily an administrator/staff management application.

Create a separate Student Dashboard, the choices would be the equipment/item just like in the POS.

Students/borrowers may still appear as BORROWERS inside borrowing records.

Example:

Borrower ID:
2026-00123

Borrower Name:
Juan Dela Cruz

The borrower does not need to have a separate application account in the
default version.

---

# 4. ADMINISTRATOR

The default administrator role is:

Laboratory Administrator

display a personal person's name such as "John Eurie Sy" if the
user log in his/her accoout using his/her registered account using google.

Use:

Laboratory Administrator

as the default administrator label.

---

# 5. CORE SYSTEM WORKFLOW

The main workflow is:

LOGIN
    ↓
DASHBOARD
    ↓
EQUIPMENT
    ↓
BORROWING REQUESTS
    ↓
APPROVAL
    ↓
ACTIVE BORROWING
    ↓
RETURN
    ↓
RECORDS / REPORTS

The system should maintain a clear relationship between these stages.

---

# 6. LOGIN

The application must start on a Login Screen.

The Login Screen should contain:

- Application logo or icon
- Application name
- Email/Username field
- Password field
- Login button
- Error message when credentials are invalid

The application MUST NOT automatically skip the Login Screen.

The Dashboard must only appear after successful authentication.

---

## Demo Login

For a frontend-only prototype, demo credentials may be used.

Example:

Email:
admin@laboratory.com

Password:
admin123

These are DEMO credentials only.

Do not represent them as production authentication.

---

# 7. LOGIN BEHAVIOR

When the application starts:

→ Show LoginScreen

After successful login:

→ Navigate to DashboardScreen

After invalid credentials:

→ Stay on LoginScreen

→ Display an understandable error message.

After logout:

→ Return to LoginScreen.

If authentication is not yet connected to a backend, use a temporary local
authentication mechanism.

Never pretend that a frontend-only login is secure authentication.

---

# 8. DASHBOARD

The Dashboard should provide a quick overview of the laboratory equipment.

Recommended dashboard information:

- Total Equipment
- Available Equipment
- Borrowed Equipment
- Pending Requests
- Overdue Borrowings
- Equipment Under Maintenance

The dashboard should be visually clean and easy to understand.

Use cards, icons, charts, or summary components where appropriate.

Do not overload the dashboard.

---

# 9. EQUIPMENT MANAGEMENT

The Equipment section manages laboratory equipment.

Each equipment record may contain:

- Equipment ID
- Equipment Name
- Category
- Description
- Total Quantity
- Available Quantity
- Status
- Location
- Condition

Possible equipment statuses:

- Available
- Borrowed
- Partially Available
- Unavailable
- Maintenance

Possible conditions:

- Good
- Fair
- Damaged
- For Maintenance

---

# 10. EQUIPMENT FEATURES

The administrator should be able to:

- View equipment
- Search equipment
- Filter equipment
- View equipment details
- Add equipment
- Edit equipment
- Update equipment status
- Update equipment quantity
- Mark equipment as maintenance

If the user asks for a simpler prototype, prioritize:

View
Search
Add
Edit
Status

Do not unnecessarily add advanced inventory features.

---

# 11. BORROWING REQUESTS

The borrowing section manages requests submitted by borrowers.

Each request can contain:

- Request ID
- Borrower ID
- Borrower Name
- Equipment ID
- Equipment Name
- Quantity
- Date Requested
- Borrow Date
- Expected Return Date
- Purpose
- Status

Possible statuses:

- Pending
- Approved
- Rejected
- Active
- Returned
- Overdue

---

# 12. BORROWING APPROVAL

The default approval workflow is:

1. Borrowing request is created.
2. Request status becomes Pending.
3. Laboratory Administrator reviews the request.
4. Administrator can approve or reject the request.
5. If approved, the request becomes an Active Borrowing.
6. Equipment availability is updated.
7. When equipment is returned, the transaction becomes Returned.
8. Equipment availability is updated again.

---

# 13. APPROVAL OPTIONS

For each pending request, provide:

Approve
Reject

When Approve is selected:

- Change status to Approved or Active according to the workflow.
- Reduce available equipment quantity.
- Update the dashboard.
- Add the transaction to active borrowings.

When Reject is selected:

- Change status to Rejected.
- Do not reduce equipment availability.

Confirmation dialogs should be used for important actions.

Example:

"Are you sure you want to approve this borrowing request?"

---

# 14. RETURN PROCESS

The administrator should be able to process returned equipment.

Return information may include:

- Transaction ID
- Borrower ID
- Borrower Name
- Equipment
- Quantity
- Borrow Date
- Return Date
- Equipment Condition
- Remarks

When equipment is returned:

1. Mark transaction as Returned.
2. Increase available quantity.
3. Record return date.
4. Record equipment condition.
5. Update dashboard statistics.

---

# 15. BORROWER IDENTIFICATION

The system should use the borrower's:

Student ID / Borrower ID

as the primary identifier.

The default system does NOT require QR scanning or RFID scanning.

If the administrator enters a Borrower ID, the application can retrieve the
borrower's information from the local database or backend.

Example:

Borrower ID:
2026-00123

Then display:

Name:
Juan Dela Cruz

Program:
BS Computer Engineering

Year:
4th Year

Only implement additional student information if required by the project.

---

# 16. NO QR/RFID BY DEFAULT

Do NOT add:

- QR scanner
- RFID scanner
- Face recognition
- Fingerprint authentication

unless the user explicitly requests them.

The primary borrower identification method is:

Borrower ID / Student ID.

---

# 17. REPORTS / RECORDS

The system may include a Records or Reports section.

Recommended information:

- Borrowing history
- Returned equipment
- Active borrowings
- Rejected requests
- Overdue transactions
- Equipment usage history

Filtering options may include:

- Date
- Equipment
- Status
- Borrower ID

For the initial prototype, a simple transaction history is sufficient.

---

# 18. SEARCH AND FILTER

The application should support search where useful.

Examples:

Search equipment by:

- Equipment ID
- Equipment name
- Category

Search borrowing records by:

- Borrower ID
- Borrower name
- Equipment
- Request ID

Filters may include:

- Status
- Date
- Category

Do not implement complicated search algorithms.

Simple Dart filtering is acceptable for local prototype data.

---

# 19. NOTIFICATIONS

The application may display simple notifications or feedback messages.

Examples:

"Borrowing request approved."

"Borrowing request rejected."

"Equipment successfully returned."

"Equipment added successfully."

Use Flutter components such as:

SnackBar
Dialog
AlertDialog

Do not implement push notifications unless the user explicitly requests
backend notification support.

---

# 20. FLUTTER ARCHITECTURE

The project should use a clean and understandable structure.

Recommended structure:

lib/
│
├── main.dart
│
├── models/
│   ├── equipment.dart
│   ├── borrowing_request.dart
│   └── borrower.dart
│
├── screens/
│   ├── login_screen.dart
│   ├── dashboard_screen.dart
│   ├── equipment_screen.dart
│   ├── borrowing_screen.dart
│   ├── active_borrowings_screen.dart
│   └── records_screen.dart
│
├── widgets/
│   ├── dashboard_card.dart
│   ├── equipment_card.dart
│   ├── borrowing_card.dart
│   └── app_drawer.dart
│
├── services/
│   ├── auth_service.dart
│   ├── equipment_service.dart
│   └── borrowing_service.dart
│
└── data/
    └── sample_data.dart

The structure may be simplified for small prototypes.

Do not create unnecessary files.

---

# 21. DART RULES

Use Dart best practices.

Prefer:

- Strong typing
- Classes/models
- Null safety
- Meaningful variable names
- Small reusable methods
- Reusable widgets
- Async/await where appropriate
- Constants for repeated values

Avoid:

- Massive main.dart files
- Duplicate UI code
- Unnecessary global variables
- Hardcoded values everywhere
- Deprecated Flutter APIs

---

# 22. STATE MANAGEMENT

For the initial version, use simple state management.

Acceptable options:

- StatefulWidget
- ChangeNotifier
- Provider

If the application becomes larger, Provider or another appropriate state
management solution may be introduced.

Do not introduce Riverpod, Bloc, GetX, Redux, or other state-management
frameworks unless the user explicitly requests them.

---

# 23. DATA STORAGE

The first prototype does NOT require XAMPP.

Possible prototype storage:

- In-memory sample data
- SharedPreferences
- Local JSON
- SQLite

For simple demonstrations, in-memory data is acceptable.

If the user wants data to persist after closing the app, recommend:

SQLite / Hive / SharedPreferences

depending on the type of data.

---

# 24. BACKEND

The final project may eventually use a real backend.

Possible architecture:

Flutter Application
        ↓
REST API
        ↓
Backend Server
        ↓
Database

Possible backend technologies:

- Node.js + Express
- Firebase
- Supabase
- PHP + MySQL

Do not select or implement a backend unless the user requests it or the
project requirements specify it.

If there is currently no backend, clearly state:

"This is currently a frontend/local prototype. Backend integration has not
yet been implemented."

---

# 25. DATABASE CONCEPT

When backend/database integration is introduced, the expected data may
include:

Users
Equipment
Borrowers
Borrowing Requests
Borrowing Transactions
Returns
Equipment Maintenance
Audit Logs

The AI agent should avoid creating an unnecessarily complicated database.

---

# 26. HARDWARE INTEGRATION

The project may include laboratory equipment borrowing hardware.

The Flutter application should be designed so hardware integration can be
added later.

Potential architecture:

Flutter App
     ↓
Backend/API
     ↓
Hardware Controller
     ↓
Equipment / Monitoring Device

Possible hardware technologies may include:

- ESP32
- Arduino
- Sensors
- RFID
- Other project-specific hardware

However:

Do NOT automatically add hardware features to the Flutter application.

Only implement the hardware communication when the user provides the actual
hardware requirements.

---

# 27. CROSS-PLATFORM DESIGN

The application must be designed for:

Android
iOS

The UI should adapt to different screen sizes.

Use:

- MediaQuery
- LayoutBuilder
- Flexible
- Expanded
- SingleChildScrollView
- ListView
- GridView

Avoid hardcoding large screen dimensions.

Avoid layouts that only work on a single phone model.

---

# 28. MOBILE DESIGN

On mobile devices:

- Navigation should be compact.
- Cards should stack vertically.
- Tables should be replaced with cards or horizontally scrollable views.
- Buttons should be touch-friendly.
- Text should remain readable.
- Forms should not overflow.
- Keyboard behavior should be considered.

Do not create desktop-only interfaces.

---

# 29. TABLET / DESKTOP DESIGN

For larger screens:

- Use NavigationRail or Sidebar where appropriate.
- Use wider dashboard layouts.
- Use DataTable when appropriate.
- Use multiple cards in rows.
- Keep content centered and readable.

The UI should not become excessively stretched on large displays.

---

# 30. UI DESIGN STYLE

The application should look:

- Professional
- Clean
- Modern
- Minimal
- Academic
- Laboratory-oriented

Use a consistent:

- Color palette
- Typography
- Button style
- Card style
- Icon style
- Spacing system

Do not use excessive animations.

Do not make the UI look like a gaming application.

---

# 31. THEME

Create a centralized Flutter ThemeData.

Example concepts:

- Primary color
- Secondary color
- Background color
- Card theme
- Input decoration theme
- Button theme
- AppBar theme

Do not repeat colors throughout every widget.

Use constants when appropriate.

---

# 32. ACCESSIBILITY

The application should have:

- Readable text
- Good contrast
- Clear labels
- Meaningful icons
- Proper button sizes
- Helpful error messages

Do not rely only on color to communicate status.

For example:

Pending → label + icon
Approved → label + icon
Rejected → label + icon

---

# 33. ERROR HANDLING

The application should gracefully handle errors.

Examples:

- Empty form
- Invalid login
- Invalid borrower ID
- Equipment unavailable
- Quantity greater than available quantity
- Failed backend request
- Failed database operation

Never allow the application to crash because of normal user input.

Display understandable messages.

---

# 34. VALIDATION

Forms should validate required fields.

Example equipment validation:

Equipment ID cannot be empty.

Equipment Name cannot be empty.

Quantity must be greater than zero.

Borrowing validation:

Borrower ID cannot be empty.

Equipment must be selected.

Quantity must be greater than zero.

Quantity cannot exceed available quantity.

Expected return date cannot be invalid.

---

# 35. SECURITY

For prototype/local applications:

Do not claim that the application has production-grade security.

For real backend implementation:

Use:

- Secure authentication
- Password hashing
- Authorization
- HTTPS
- Server-side validation
- Database access controls
- Secure API handling

Never store production passwords in plain text.

---

# 36. OFFLINE / ONLINE

If the application is currently frontend-only:

It may operate using local/sample data.

When backend integration is added:

The application should handle:

- Loading state
- Internet errors
- Server errors
- Empty data
- Retry actions

Do not assume internet connectivity is always available.

---

# 37. PROJECT DEVELOPMENT PHASES

Follow these phases when helping build the project.

## PHASE 1 — UI PROTOTYPE

Implement:

- Login
- Dashboard
- Equipment
- Borrowing Requests
- Approval
- Active Borrowings
- Returns
- Records

Use sample/local data.

No backend required.

---

## PHASE 2 — LOCAL DATA

Add:

- Local persistence
- Models
- Services
- Local storage

Ensure data survives app restarts if required.

---

## PHASE 3 — BACKEND

Connect:

Flutter
↓
API
↓
Database

Replace temporary sample data with real database data.

---

## PHASE 4 — HARDWARE

Connect the Flutter application/backend to the project's laboratory
equipment hardware.

Implement only the communication required by the actual hardware.

---

## PHASE 5 — TESTING

Test:

- Login
- Navigation
- Equipment management
- Borrowing request
- Approval
- Rejection
- Return
- Quantity updates
- Search
- Filtering
- Mobile layout
- iOS layout
- Android layout
- Error handling

---

# 38. TESTING RULES

When generating a feature, provide a short testing checklist.

Example:

Test 1:
Open app.

Expected:
Login screen appears.

Test 2:
Enter valid demo credentials.

Expected:
Dashboard opens.

Test 3:
Enter invalid credentials.

Expected:
Error appears and dashboard does not open.

Test 4:
Approve borrowing request.

Expected:
Request changes to Active and available quantity decreases.

---

# 39. DEBUGGING

When the user reports:

- "not working"
- "blank screen"
- "app crashes"
- "login doesn't work"
- "button doesn't work"
- "dashboard doesn't show"
- "Flutter error"
- "overflow"
- "RenderFlex overflow"
- "LateInitializationError"
- "Null check operator used on a null value"

Do not immediately rewrite unrelated features.

First identify the likely cause.

Check:

1. Imports
2. File names
3. Widget names
4. Routes
5. State management
6. Null safety
7. Controllers
8. setState
9. Provider configuration
10. BuildContext
11. Navigation
12. Asset paths
13. pubspec.yaml
14. Platform-specific code
15. Console error messages

If the user asks for a complete fix, provide the complete corrected file(s).

---

# 40. ASSET RULES

If images or logos are required:

Use placeholder assets unless the user provides the actual assets.

For example:

assets/images/logo.png

If an asset is added:

Make sure pubspec.yaml is updated.

Never reference a nonexistent asset.

---

# 41. DEPENDENCY RULES

Avoid unnecessary packages.

Prefer Flutter's built-in widgets whenever possible.

If a package is required:

1. Explain why it is needed.
2. Provide the pubspec.yaml dependency.
3. Explain the installation command.
4. Make sure the code matches the package version being used.

Do not add dependencies simply for visual effects that can be implemented
with standard Flutter widgets.

---

# 42. CODE GENERATION RULES

When the user asks for code:

Provide complete, copy-paste-ready code.

Clearly label each file.

Example:

## lib/main.dart

```dart
// complete code