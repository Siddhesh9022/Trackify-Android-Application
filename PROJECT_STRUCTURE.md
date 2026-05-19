# Trackify Flutter Project Structure

## Complete Directory Tree

```
Trackify/
├── .gitignore                              # Git ignore rules
├── pubspec.yaml                            # Project dependencies & metadata
├── README.md                               # Project documentation
├── DEVELOPMENT.md                          # Development guide
│
├── lib/
│   ├── main.dart                          # App entry point with MultiProvider setup
│   │
│   ├── models/
│   │   └── app_models.dart                # 8 data model classes with fromJson factories
│   │       ├── User
│   │       ├── LoginResponse
│   │       ├── Expense
│   │       ├── Income
│   │       ├── Bank
│   │       ├── Saving
│   │       ├── SIPPayment
│   │       └── MonthlySummary
│   │
│   ├── services/
│   │   └── api_service.dart               # API client with Dio, 35+ endpoints, auth interceptor
│   │       ├── Dio instance setup
│   │       ├── Token management
│   │       ├── Auth endpoints
│   │       ├── Expense endpoints
│   │       ├── Income endpoints
│   │       ├── Bank endpoints
│   │       ├── Savings endpoints
│   │       ├── SIP Payment endpoints
│   │       └── Summary endpoints
│   │
│   ├── providers/
│   │   ├── auth_provider.dart             # Authentication state management
│   │   │   ├── login(email, password)
│   │   │   ├── signup(email, password)
│   │   │   ├── logout()
│   │   │   └── checkAuthStatus()
│   │   │
│   │   └── dashboard_provider.dart        # Dashboard state management
│   │       ├── Expense operations
│   │       ├── Income operations
│   │       ├── Bank operations
│   │       ├── Savings operations
│   │       ├── SIP payment recording
│   │       ├── Month navigation
│   │       └── Data loading
│   │
│   ├── screens/
│   │   ├── login_screen.dart              # Login/signup interface
│   │   │   ├── Email field
│   │   │   ├── Password field
│   │   │   ├── Signup toggle
│   │   │   ├── Password visibility toggle
│   │   │   ├── Loading indicator
│   │   │   └── Error display
│   │   │
│   │   ├── signup_page.dart               # Dedicated signup screen
│   │   │   ├── Email input
│   │   │   ├── Password input
│   │   │   ├── Confirm password
│   │   │   └── Form validation
│   │   │
│   │   ├── dashboard_screen.dart          # Main application screen
│   │   │   ├── Month selector
│   │   │   ├── Summary cards (Balance, Income, Expense)
│   │   │   ├── TabBar navigation (Expenses, Income, Banks, Savings)
│   │   │   ├── Tab content views
│   │   │   ├── Modals for adding/editing
│   │   │   ├── SIP payment recording
│   │   │   ├── Logout functionality
│   │   │   └── FAB for quick actions
│   │   │
│   │   ├── add_edit_expense_screen.dart   # Expense form
│   │   │   ├── Amount input
│   │   │   ├── Category dropdown
│   │   │   ├── Payment source (Cash/Banks)
│   │   │   ├── Day selector
│   │   │   ├── Description field
│   │   │   └── Save/Cancel buttons
│   │   │
│   │   ├── add_edit_income_screen.dart    # Income form
│   │   │   ├── Amount input
│   │   │   ├── Source field
│   │   │   ├── Day selector
│   │   │   ├── Description field
│   │   │   └── Save/Cancel buttons
│   │   │
│   │   ├── add_bank_screen.dart           # Bank account form
│   │   │   ├── Bank name field
│   │   │   ├── Account number field
│   │   │   ├── Initial balance field
│   │   │   └── Add/Cancel buttons
│   │   │
│   │   └── add_edit_saving_screen.dart    # Savings/SIP form
│   │       ├── Name field
│   │       ├── Saving type dropdown
│   │       ├── Amount input
│   │       ├── Monthly contribution
│   │       ├── Bank linking (SIP only)
│   │       ├── SIP day selector (SIP only)
│   │       ├── Description field
│   │       └── Save/Cancel buttons
│   │
│   ├── widgets/
│   │   ├── summary_card.dart              # Reusable summary display card
│   │   │   ├── Title
│   │   │   ├── Amount
│   │   │   ├── Color customization
│   │   │   └── Size variants (small/large)
│   │   │
│   │   ├── expense_item.dart              # Expense list item widget
│   │   │   ├── Category icon
│   │   │   ├── Category name
│   │   │   ├── Description
│   │   │   ├── Amount
│   │   │   └── Delete action
│   │   │
│   │   ├── income_item.dart               # Income list item widget
│   │   │   ├── Source icon
│   │   │   ├── Source name
│   │   │   ├── Description
│   │   │   ├── Amount in green
│   │   │   └── Delete action
│   │   │
│   │   ├── bank_card.dart                 # Bank account card widget
│   │   │   ├── Bank name
│   │   │   ├── Account balance
│   │   │   ├── Account number
│   │   │   ├── Colored background
│   │   │   └── Delete action
│   │   │
│   │   └── saving_card.dart               # Savings/SIP card widget
│   │       ├── Saving name
│   │       ├── Saving type
│   │       ├── Current amount
│   │       ├── Monthly contribution (if set)
│   │       ├── Linked bank (if SIP)
│   │       ├── Record payment button (SIP only)
│   │       └── Delete action
│   │
│   └── theme/
│       └── app_theme.dart                 # Global theme & styling
│           ├── Color constants
│           ├── Material 3 light theme
│           ├── Typography scale
│           ├── Button styles
│           ├── Input decoration
│           └── Card styling
│
├── test/
│   └── widget_test.dart                   # Example tests (optional)
│
└── analysis_options.yaml                  # Dart linter configuration
```

## File Descriptions

### Core Files

#### `main.dart`
- **Purpose**: Application entry point
- **Components**: 
  - `MyApp`: MaterialApp with MultiProvider setup
  - `RootScreen`: Conditional routing based on auth state
- **Providers**: ApiService, AuthProvider, DashboardProvider
- **Theme**: AppTheme.lightTheme

#### `pubspec.yaml`
- **Purpose**: Flutter project configuration
- **Contains**:
  - Flutter SDK version constraints
  - Package dependencies (11 packages)
  - Asset configuration
  - Platform-specific settings

### Models (`lib/models/`)

#### `app_models.dart`
- **8 Data Classes**:
  1. `User` - User profile data
  2. `LoginResponse` - Auth API response
  3. `Expense` - Expense transaction
  4. `Income` - Income transaction
  5. `Bank` - Bank account
  6. `Saving` - Savings/SIP goal
  7. `SIPPayment` - Payment record
  8. `MonthlySummary` - Monthly totals

- **Features**:
  - `fromJson()` factory constructors
  - Proper type conversions
  - All fields documented

### Services (`lib/services/`)

#### `api_service.dart`
- **HTTP Client**: Dio with BaseOptions
- **Configuration**:
  - Base URL: `http://localhost:8000`
  - Timeouts: 30 seconds
  - Content Type: application/json

- **Features**:
  - Bearer token interceptor
  - Auto-logout on 401
  - Token persistence with SharedPreferences
  - 35+ endpoint methods

- **Endpoint Categories**:
  - Authentication (login, signup)
  - Expenses (CRUD, monthly)
  - Income (CRUD, monthly)
  - Banks (get, add, delete)
  - Savings (CRUD)
  - SIP Payments (record, history)
  - Summary (get monthly summary)

### Providers (`lib/providers/`)

#### `auth_provider.dart`
- **Type**: ChangeNotifier for state management
- **Properties**:
  - `user` - Current user profile
  - `isLoading` - Loading state
  - `error` - Error message
  - `isLoggedIn` - Auth status

- **Methods**:
  - `login()` - Direct login
  - `signup()` - User registration
  - `logout()` - Clear session
  - `checkAuthStatus()` - Restore session

#### `dashboard_provider.dart`
- **Type**: ChangeNotifier for state management
- **Properties**:
  - `expenses`, `income`, `banks`, `savings` - Data lists
  - `summary` - Monthly summary
  - `currentYear`, `currentMonth` - Navigation state
  - `isLoading`, `error` - Status

- **Methods** (15+):
  - Data loading: `loadDashboardData()`, etc.
  - Expense: `addExpense()`, `deleteExpense()`, etc.
  - Income: `addIncome()`, `deleteIncome()`, etc.
  - Bank: `addBank()`, `deleteBank()`, etc.
  - Savings: `addSaving()`, `deleteSaving()`, etc.
  - SIP: `recordSIPPayment()`, `getSIPHistory()`, etc.
  - Navigation: `previousMonth()`, `nextMonth()`

### Screens (`lib/screens/`)

#### `login_screen.dart`
- **Purpose**: Authentication interface
- **Features**:
  - Login/signup toggle
  - Email and password fields
  - Password visibility toggle
  - Loading spinner
  - Error message display
  - Form validation

#### `dashboard_screen.dart`
- **Purpose**: Main application interface
- **Sections**:
  - AppBar with logout
  - Month selector with navigation
  - Summary cards (Balance, Income, Expense)
  - TabBar with 4 tabs
  - Tab contents with add/delete functionality
  - FAB for quick expense entry
  - Modals for CRUD operations

#### `add_edit_expense_screen.dart`
- **Purpose**: Expense entry form
- **Fields**: Amount, Category, Payment Source, Day, Description
- **Features**: Validation, error handling, loading state

#### `add_edit_income_screen.dart`
- **Purpose**: Income entry form
- **Fields**: Amount, Source, Day, Description
- **Features**: Form validation, error handling

#### `add_bank_screen.dart`
- **Purpose**: Bank account setup
- **Fields**: Bank Name, Account Number, Initial Balance
- **Features**: Input validation, error handling

#### `add_edit_saving_screen.dart`
- **Purpose**: Savings/SIP goal setup
- **Fields**: Name, Type, Amount, Monthly Contribution, Bank Link, SIP Day, Description
- **Conditional**: Shows bank link and SIP day only for SIP type

### Widgets (`lib/widgets/`)

#### `summary_card.dart`
- **Purpose**: Display financial summary
- **Props**: title, amount, color, isSmall
- **Features**: Colored background, icon indication

#### `expense_item.dart`
- **Purpose**: Expense list item
- **Features**: Category icon, edit/delete actions

#### `income_item.dart`
- **Purpose**: Income list item
- **Features**: Amount in green, edit/delete actions

#### `bank_card.dart`
- **Purpose**: Bank account display
- **Features**: Colored card, balance, account number, delete action

#### `saving_card.dart`
- **Purpose**: Savings/SIP display
- **Features**: Type badge, linked bank indicator, record payment button

### Theme (`lib/theme/`)

#### `app_theme.dart`
- **Colors**: 10 color constants (primary, secondary, success, danger, etc.)
- **Light Theme**: Complete Material 3 configuration
- **Typography**: 8-level text scale
- **Components**: Button, input, card styling
- **Customization**: Purple primary color, rounded corners

## Data Flow

### Authentication Flow
```
User Input → LoginScreen
   ↓
AuthProvider.login() → ApiService.login()
   ↓
Save token → SharedPreferences
   ↓
Set user state → notifyListeners()
   ↓
RootScreen redirects → DashboardScreen
```

### Data Loading Flow
```
DashboardScreen.initState()
   ↓
DashboardProvider.loadDashboardData()
   ↓
Future.wait([5 parallel API calls])
   ↓
Update all state lists
   ↓
notifyListeners()
   ↓
Consumer rebuilds UI with new data
```

### Adding Expense Flow
```
User fills form → AddExpenseDialog
   ↓
Tap "Add" button → DashboardProvider.addExpense()
   ↓
ApiService.addExpense() → POST /expenses/add
   ↓
Backend creates record → Returns Expense object
   ↓
Update provider state
   ↓
notifyListeners() → Dashboard updates
   ↓
Show success snackbar
```

### SIP Payment Recording Flow
```
User taps "Record Payment"
   ↓
Show payment dialog
   ↓
User confirms amount
   ↓
DashboardProvider.recordSIPPayment()
   ↓
ApiService.recordSIPPayment() → POST /sip-payment/record
   ↓
Backend:
   - Deduct from bank balance
   - Add to savings amount
   - Create payment record
   ↓
notifyListeners()
   ↓
Dashboard updates all data
   ↓
Show success message
```

## State Management Architecture

### Provider Hierarchy
```
MultiProvider (main.dart)
├── ApiService (singleton)
├── AuthProvider
│   └── Uses: ApiService
└── DashboardProvider
    └── Uses: ApiService
```

### Widget Consumers
```
Consumer<DashboardProvider>
├── Reads multiple properties
├── Rebuilds on any notifyListeners()
└── Can read with context.read() in event handlers

Consumer<AuthProvider>
├── Checks isLoggedIn
├── Redirects to appropriate screen
└── Observes loading/error states
```

## Key Features Architecture

### 1. Month Navigation
- Current year/month stored in provider
- Previous/Next month methods with year boundary handling
- All data automatically reloads on month change

### 2. Bank-Linked SIP
- Saving model has optional `bankId` field
- SIP payment deducts from linked bank
- Atomic operation: bank balance ↓ + saving amount ↑

### 3. Persistent Authentication
- Token saved to SharedPreferences
- Automatically loaded on app startup
- Auto-logout on 401 Unauthorized

### 4. Parallel Data Loading
- All 5 data types loaded simultaneously with `Future.wait()`
- Significantly faster than sequential loading
- Single loading indicator for entire dashboard

### 5. Form Validation
- Email format validation in auth
- Amount validation in financial screens
- Required field checks
- Day range validation (1-31)

## Performance Considerations

### Optimizations
1. **ListView.builder**: Renders only visible items
2. **Parallel API calls**: Loads multiple data simultaneously
3. **Consumer widgets**: Only rebuilds subtree on change
4. **SharedPreferences**: Lightweight persistence
5. **Dio caching**: Can be added for GET requests

### Future Improvements
1. Add offline sync capability
2. Implement local caching layer
3. Optimize image loading
4. Add pagination for large lists
5. Implement background sync

## Testing Strategy

### Unit Tests
- Test providers independently
- Mock ApiService
- Verify state changes

### Widget Tests
- Test UI rendering
- Simulate user interactions
- Verify navigation

### Integration Tests
- Full user flows
- API integration
- Database operations

## Deployment Checklist

- [ ] Update `baseUrl` in api_service.dart
- [ ] Bump version in pubspec.yaml
- [ ] Run `flutter pub get`
- [ ] Run `flutter analyze`
- [ ] Run tests: `flutter test`
- [ ] Build APK: `flutter build apk --release`
- [ ] Build AAB: `flutter build appbundle --release`
- [ ] Build iOS: `flutter build ios --release`
- [ ] Sign releases
- [ ] Upload to stores

## Common Development Patterns

### Adding a new API endpoint
1. Add method to `ApiService`
2. Add model class if needed
3. Add provider method
4. Create screen/dialog
5. Add navigation
6. Test integration

### Handling errors
1. Wrap API calls in try-catch
2. Update provider `_error` field
3. Call `notifyListeners()`
4. Show error in UI with SnackBar
5. Provide retry option

### Responsive design
1. Use `MediaQuery` for device size
2. Flexible/Expanded for responsive layout
3. Test on multiple screen sizes
4. Use constant spacing values

---

**Last Updated**: January 2024  
**Flutter SDK**: 3.0+  
**Dart SDK**: 3.0+
