# Trackify Flutter Mobile App - Testing Checklist

## 🧪 Pre-Launch Testing Checklist

Use this comprehensive checklist to ensure all features work correctly before deploying to app stores or production.

---

## 1️⃣ Setup & Installation

- [ ] **Flutter SDK installed** - `flutter --version` shows 3.0+
- [ ] **Dart SDK installed** - `dart --version` shows 3.0+
- [ ] **Dependencies installed** - `flutter pub get` runs without errors
- [ ] **No build errors** - `flutter analyze` shows no issues
- [ ] **App builds successfully** - `flutter run` launches without errors
- [ ] **Backend running** - Server accessible at configured URL
- [ ] **Internet connectivity** - Device/emulator has network access
- [ ] **Correct API URL** - Backend URL configured in `api_service.dart`

---

## 2️⃣ Authentication Testing

### Login Screen
- [ ] **Screen loads** - Login screen displays correctly
- [ ] **Email field** - Can enter email text
- [ ] **Password field** - Shows/hides with toggle button
- [ ] **Login button** - Is clickable and shows loading state
- [ ] **Error display** - Shows error messages from backend
- [ ] **Signup toggle** - Can switch to signup view
- [ ] **Form validation** - Shows error when fields empty

### Signup Flow
- [ ] **Signup fields** - Email, password, confirm password visible
- [ ] **Password validation** - Confirms password must match
- [ ] **Valid signup** - Successfully creates new account
- [ ] **Duplicate user** - Shows error for existing email
- [ ] **Auto-login** - Redirects to dashboard after signup
- [ ] **Back to login** - Can return to login screen

### Authentication Persistence
- [ ] **Token saved** - Token stored in SharedPreferences
- [ ] **Auto-login** - App restores session on restart
- [ ] **Logout works** - Logout button clears session
- [ ] **Expired token** - Auto-logout on 401 response
- [ ] **Network errors** - Graceful handling of connection errors

---

## 3️⃣ Dashboard Functionality

### Initial Load
- [ ] **Dashboard loads** - After login displays main interface
- [ ] **Month displayed** - Current month/year shown
- [ ] **Summary cards** - Balance, income, expense cards visible
- [ ] **Tabs visible** - 4 tabs (Expenses, Income, Banks, Savings) shown
- [ ] **No errors** - No console errors during load
- [ ] **Loading state** - Shows spinner while loading data

### Month Navigation
- [ ] **Previous month** - Left arrow navigates to previous month
- [ ] **Next month** - Right arrow navigates to next month
- [ ] **Year wrapping** - December → January advances year
- [ ] **Data refreshes** - Month change loads new data
- [ ] **Boundary handling** - Can't go before records exist

### Summary Display
- [ ] **Balance calculated** - Income - Expense = Balance
- [ ] **Colors correct** - Balance blue, income green, expense red
- [ ] **Amount formatted** - Shows ₹ symbol and 2 decimals
- [ ] **Updates real-time** - Summary updates after transactions

### Logout
- [ ] **Logout button** - Present in AppBar
- [ ] **Confirmation dialog** - Shows "Are you sure?"
- [ ] **Clears session** - Removes token after logout
- [ ] **Redirects** - Returns to login screen

---

## 4️⃣ Expense Management

### Expenses Tab
- [ ] **Tab displays** - List of expenses visible
- [ ] **Empty state** - Shows message when no expenses
- [ ] **Expense items** - Category, description, amount shown
- [ ] **Icons correct** - Appropriate icons per category
- [ ] **Date display** - Shows day of transaction

### Add Expense
- [ ] **FAB clickable** - Plus button opens menu
- [ ] **Amount input** - Can enter numeric value
- [ ] **Category dropdown** - All 9 categories visible and selectable
- [ ] **Payment source** - Cash and bank accounts shown
- [ ] **Description field** - Optional description input works
- [ ] **Day selector** - Can change transaction day
- [ ] **Validation** - Cannot add without amount
- [ ] **Success** - Shows confirmation after adding
- [ ] **List updates** - New expense appears in list

### Delete Expense
- [ ] **Delete action** - Accessible from popup menu
- [ ] **Confirmation** - Shows delete confirmation
- [ ] **Success** - Expense removed from list
- [ ] **API call** - Backend receives delete request

### Expense Persistence
- [ ] **Navigate away** - Returns with same expenses
- [ ] **Month change** - Returns to same expenses
- [ ] **Refresh** - Expenses remain after app restart

---

## 5️⃣ Income Management

### Income Tab
- [ ] **Tab displays** - List of income entries visible
- [ ] **Empty state** - Shows message when no income
- [ ] **Income items** - Source, description, amount shown
- [ ] **Green color** - Amount displayed in green
- [ ] **Amount formatted** - ₹ symbol and decimal places

### Add Income
- [ ] **Add action** - Can open add income form
- [ ] **Source field** - Can enter income source
- [ ] **Amount input** - Accepts numeric value
- [ ] **Day selector** - Can set transaction day
- [ ] **Description field** - Optional description works
- [ ] **Validation** - Requires amount and source
- [ ] **Success** - Confirmation after adding
- [ ] **List updates** - New income appears in list

### Delete Income
- [ ] **Delete action** - Accessible from menu
- [ ] **Confirmation** - Shows confirmation dialog
- [ ] **Removed** - Income deleted from list
- [ ] **Persistent** - Doesn't reappear on refresh

---

## 6️⃣ Bank Management

### Banks Tab
- [ ] **Tab displays** - List of bank accounts visible
- [ ] **Bank cards** - Styled cards with bank info shown
- [ ] **Account numbers** - Last 4 digits or full number visible
- [ ] **Balances** - Current balance displayed correctly
- [ ] **Purple cards** - Cards styled with app colors

### Add Bank
- [ ] **Add action** - Opens bank form
- [ ] **Bank name** - Can enter bank name
- [ ] **Account number** - Can enter account number
- [ ] **Initial balance** - Can set opening balance
- [ ] **Validation** - All fields required
- [ ] **Success** - Bank added to list
- [ ] **New card** - New bank card appears

### Delete Bank
- [ ] **Delete action** - Available from popup menu
- [ ] **Confirmation** - Shows confirmation dialog
- [ ] **Removed** - Bank card disappears
- [ ] **SIPs affected** - SIPs using bank still accessible

### Bank-Linked Expenses
- [ ] **Payment source** - Bank appears in expense dropdown
- [ ] **Selection works** - Can select bank for payment
- [ ] **Persists** - Bank source saved with expense

---

## 7️⃣ Savings & SIP Management

### Savings Tab
- [ ] **Tab displays** - List of savings visible
- [ ] **Empty state** - Shows message when no savings
- [ ] **Saving cards** - Name, type, amount shown
- [ ] **Type displayed** - General/SIP/FD/RD shown

### Add Saving (General)
- [ ] **Add action** - Opens savings form
- [ ] **Name field** - Can enter saving goal name
- [ ] **Type dropdown** - Can select "General"
- [ ] **Amount input** - Current amount required
- [ ] **Monthly contribution** - Optional field
- [ ] **Description** - Optional description
- [ ] **No bank** - Bank link hidden for General type
- [ ] **Saved** - General saving added to list

### Add SIP
- [ ] **Type dropdown** - Can select "SIP"
- [ ] **Bank selection** - Shows available banks
- [ ] **SIP day** - Can enter payment day (1-28)
- [ ] **Validation** - Day must be 1-28
- [ ] **Monthly contribution** - Required for SIP
- [ ] **Saved** - SIP added to list
- [ ] **Indicator** - Shows linked bank on card

### Delete Saving
- [ ] **Delete action** - Available from menu
- [ ] **Confirmation** - Asks for confirmation
- [ ] **Removed** - Saving deleted from list
- [ ] **Persistent** - Doesn't reappear

---

## 8️⃣ SIP Payment Recording

### Payment Recording
- [ ] **Button visible** - "Record Payment" for bank-linked SIPs
- [ ] **Button hidden** - Not visible for non-linked savings
- [ ] **Dialog opens** - Shows payment recording form
- [ ] **Amount prefilled** - Monthly contribution auto-fills
- [ ] **Can edit** - Amount editable
- [ ] **Description field** - Optional notes input
- [ ] **Validation** - Requires amount

### Payment Processing
- [ ] **API called** - Backend receives payment request
- [ ] **Bank deducted** - Bank balance decreases
- [ ] **Saving increased** - Saving amount increases
- [ ] **Success message** - Shows confirmation
- [ ] **Data refreshes** - Dashboard updates all values
- [ ] **History record** - Payment appears in history

### Payment History
- [ ] **History accessible** - Can view past payments
- [ ] **Records show** - All payments listed with dates
- [ ] **Amounts correct** - Payment amounts accurate
- [ ] **Chronological** - Payments ordered by date

### Bank Balance Updates
- [ ] **Deduction accurate** - Balance decreases by payment amount
- [ ] **Immediate** - Updates right after payment
- [ ] **Persists** - Balance change saved
- [ ] **Visible** - New balance shown in Banks tab

---

## 9️⃣ Summary & Dashboard

### Summary Calculation
- [ ] **Income total** - Sum of all monthly income
- [ ] **Expense total** - Sum of all monthly expenses
- [ ] **Balance** - Income - Expense calculation correct
- [ ] **Updates real-time** - Changes when transactions added
- [ ] **Month specific** - Different for each month

### Summary Display
- [ ] **Three cards** - Balance, Income, Expense cards shown
- [ ] **Color coding** - Correct colors per card
- [ ] **Amounts** - Formatted with ₹ and decimals
- [ ] **Responsive** - Cards fit on all screen sizes
- [ ] **Padding** - Proper spacing between cards

---

## 🔟 UI/UX Testing

### Responsive Design
- [ ] **Phone portrait** - Works on portrait orientation
- [ ] **Phone landscape** - Works on landscape (if supported)
- [ ] **Small screens** - 4.5" screen displays correctly
- [ ] **Large screens** - 6.5"+ screen displays correctly
- [ ] **Text readable** - Font sizes appropriate

### Navigation
- [ ] **Tab switching** - Smooth tab transitions
- [ ] **Back button** - Returns to previous screen
- [ ] **Modal closes** - Can close dialogs/modals
- [ ] **No crashes** - Navigation doesn't cause errors

### Form Input
- [ ] **Keyboard appears** - Numeric for amounts
- [ ] **Numbers only** - Amount fields reject letters
- [ ] **Focus visible** - Input focus clearly marked
- [ ] **Cleared on submit** - Fields clear after successful add
- [ ] **Error highlighting** - Validation errors shown

### Loading States
- [ ] **Spinner shows** - Loading indicator visible during API calls
- [ ] **Button disabled** - Submit buttons disabled while loading
- [ ] **Dismissible** - Can cancel operations
- [ ] **Timeout handling** - Handles slow networks

### Error Display
- [ ] **Error messages** - Clear error text displayed
- [ ] **Not technical** - User-friendly error messages
- [ ] **Dismissible** - Can close error messages
- [ ] **Retry option** - Can retry failed operations

---

## 1️⃣1️⃣ Performance Testing

### Load Times
- [ ] **App starts** - Launches within 3 seconds
- [ ] **Dashboard loads** - Displays within 2 seconds
- [ ] **List rendering** - Large lists scroll smoothly
- [ ] **No freezing** - UI remains responsive

### Memory Usage
- [ ] **No memory leaks** - Memory usage stable over time
- [ ] **Controllers disposed** - No resource leaks
- [ ] **Images optimized** - No excessive memory for images
- [ ] **Background processes** - Only necessary services running

### Network Efficiency
- [ ] **Minimal requests** - Not making redundant API calls
- [ ] **Data caching** - Same data not requested repeatedly
- [ ] **Offline resilient** - Graceful handling of no connection
- [ ] **Timeout handling** - Proper handling of slow networks

---

## 1️⃣2️⃣ Security Testing

### Authentication
- [ ] **Password hidden** - Password field shows dots/asterisks
- [ ] **Token secure** - Token not logged/exposed
- [ ] **HTTPS ready** - Can connect to HTTPS backend
- [ ] **Logout secure** - Token completely cleared

### Data Protection
- [ ] **No hardcoded credentials** - No passwords in code
- [ ] **No sensitive logging** - Sensitive data not logged
- [ ] **Input validation** - Prevents injection attacks
- [ ] **Error messages** - Don't expose system details

### User Privacy
- [ ] **No unnecessary permissions** - Only required permissions
- [ ] **Data encrypted** - Sensitive data at rest encrypted
- [ ] **Minimal tracking** - No unnecessary analytics

---

## 1️⃣3️⃣ Backend Integration Testing

### API Connectivity
- [ ] **Login endpoint** - Successful authentication
- [ ] **Add expense** - API receives correct data
- [ ] **Add income** - API receives correct data
- [ ] **Add bank** - Bank created in database
- [ ] **Add saving** - Saving created in database
- [ ] **Record SIP** - Payment processed correctly

### Error Handling
- [ ] **Invalid credentials** - Handled gracefully
- [ ] **Network error** - Shows retry option
- [ ] **Server error** - Displays user-friendly error
- [ ] **Timeout** - Handled with retry
- [ ] **Bad request** - Shows validation error

### Data Consistency
- [ ] **Data accurate** - Matches backend database
- [ ] **No duplication** - Same data doesn't appear twice
- [ ] **Sync working** - Mobile and web show same data
- [ ] **Atomic operations** - SIP payment deducts and adds atomically

---

## 1️⃣4️⃣ Device Testing

### Android
- [ ] **Android 8+** - Runs on Oreo and above
- [ ] **Permission handling** - Requests handled correctly
- [ ] **Notifications** - If implemented, work correctly
- [ ] **Back button** - Proper back navigation
- [ ] **Landscape mode** - Supports orientation change

### iOS (if building)
- [ ] **iOS 11+** - Runs on supported versions
- [ ] **Safe area** - Layout respects notches
- [ ] **Platform widgets** - Uses native iOS components
- [ ] **Permissions** - Requests work correctly

### Emulators & Real Devices
- [ ] **Android emulator** - Works on Google Play emulator
- [ ] **iOS simulator** - Works on Xcode simulator
- [ ] **Real Android** - Tested on physical Android phone
- [ ] **Real iOS** - Tested on physical iPhone (if building)

---

## 1️⃣5️⃣ Cross-Platform Testing

### Web Frontend Comparison
- [ ] **Same features** - All features available in mobile
- [ ] **Consistent data** - Matches web frontend data
- [ ] **Identical flows** - Same user workflows
- [ ] **Sync working** - Real-time sync between platforms

### Multi-Device Testing
- [ ] **Same data** - Adding on mobile shows on web
- [ ] **Real-time update** - Changes visible on other devices
- [ ] **No conflicts** - Simultaneous updates handled
- [ ] **History preserved** - All data history intact

---

## 1️⃣6️⃣ Accessibility Testing

### UI Accessibility
- [ ] **Touch targets** - Buttons at least 48x48 dp
- [ ] **Text contrast** - Sufficient color contrast
- [ ] **Font sizes** - Readable on all screens
- [ ] **Focus visible** - Clear focus indication

### Screen Reader (if applicable)
- [ ] **Labels provided** - All UI elements labeled
- [ ] **Hierarchy** - Logical heading structure
- [ ] **Interactive elements** - Properly marked
- [ ] **Alternative text** - Images have descriptions

---

## 1️⃣7️⃣ Localization & Internationalization

### Current Language Support
- [ ] **English** - All text in English
- [ ] **Currency** - ₹ (Indian Rupee) symbol correct
- [ ] **Date format** - Dates formatted correctly
- [ ] **Number format** - Decimals and thousands separators correct

### Future Localization
- [ ] **String extraction** - Ready for translations
- [ ] **Number/date handling** - Uses intl package correctly
- [ ] **No hardcoding** - Strings parameterizable

---

## 1️⃣8️⃣ Edge Cases & Error Scenarios

### Empty States
- [ ] **No expenses** - Shows appropriate message
- [ ] **No income** - Shows appropriate message
- [ ] **No banks** - Shows appropriate message
- [ ] **No savings** - Shows appropriate message
- [ ] **First time user** - Handles empty app gracefully

### Boundary Conditions
- [ ] **Very large amounts** - Handles properly (no overflow)
- [ ] **Very small amounts** - Decimal precision maintained
- [ ] **Maximum day (31)** - Handles correctly
- [ ] **Minimum day (1)** - Handles correctly
- [ ] **Month boundaries** - Year transitions work

### Network Issues
- [ ] **Offline mode** - Graceful degradation
- [ ] **Slow network** - Doesn't crash, shows loading
- [ ] **Connection loss** - Retry mechanism works
- [ ] **Server down** - User-friendly error message
- [ ] **Timeouts** - Handled with retry option

### Concurrent Operations
- [ ] **Rapid additions** - Handles multiple adds quickly
- [ ] **Overlapping requests** - Race conditions handled
- [ ] **Refresh during load** - Doesn't cause errors
- [ ] **Navigation during API call** - Handles gracefully

---

## 1️⃣9️⃣ Documentation Testing

### User Documentation
- [ ] **README clear** - Easy to understand setup
- [ ] **Quick Start works** - Following guide launches app
- [ ] **Screenshots helpful** - Visuals aid understanding
- [ ] **Examples useful** - Code examples correct and runnable

### Developer Documentation
- [ ] **Architecture clear** - Easy to understand codebase
- [ ] **API docs accurate** - Matches implementation
- [ ] **Code comments helpful** - Complex logic explained
- [ ] **Contributing guide** - Easy for new developers

---

## 2️⃣0️⃣ Final Deployment Checklist

### Pre-Build
- [ ] **Code reviewed** - No obvious issues remaining
- [ ] **Tests passing** - All test cases pass
- [ ] **Warnings fixed** - No console warnings
- [ ] **Dependencies updated** - Latest versions compatible
- [ ] **Version bumped** - Updated in pubspec.yaml

### Build
- [ ] **APK builds** - `flutter build apk --release` succeeds
- [ ] **AAB builds** - `flutter build appbundle --release` succeeds
- [ ] **iOS builds** - `flutter build ios --release` succeeds (if applicable)
- [ ] **No errors** - Build process clean with no errors
- [ ] **Signed correctly** - Builds signed with proper keys

### Release Preparation
- [ ] **API URL correct** - Points to production server
- [ ] **Logging disabled** - Debug logs removed/disabled
- [ ] **Error tracking** - Production error tracking enabled (if used)
- [ ] **Crash reporting** - Crash reporting configured
- [ ] **Analytics ready** - Analytics tracking set up (if used)

### Store Submission
- [ ] **Store listing** - Screenshots and description ready
- [ ] **Privacy policy** - Privacy policy page prepared
- [ ] **Terms of service** - Terms page prepared
- [ ] **Permissions explained** - All permissions justified
- [ ] **Category correct** - App category set appropriately

---

## Test Results Summary

| Category | Tests | Passed | Failed | Notes |
|----------|-------|--------|--------|-------|
| Setup & Installation | 8 | ☐ | ☐ | |
| Authentication | 11 | ☐ | ☐ | |
| Dashboard | 12 | ☐ | ☐ | |
| Expenses | 11 | ☐ | ☐ | |
| Income | 9 | ☐ | ☐ | |
| Banks | 10 | ☐ | ☐ | |
| Savings/SIP | 16 | ☐ | ☐ | |
| Performance | 4 | ☐ | ☐ | |
| Security | 7 | ☐ | ☐ | |
| UI/UX | 13 | ☐ | ☐ | |
| **Total** | **101** | **☐** | **☐** | |

---

## Sign-Off

- **QA Lead**: __________________ Date: __________
- **Developer**: ________________ Date: __________
- **Product Owner**: ___________ Date: __________

---

## Notes & Known Issues

```
[Space for documenting any issues or special notes]


```

---

**Testing Completed**: ☐ Yes ☐ No
**Ready for Production**: ☐ Yes ☐ No

**Date**: __________
**Tester**: __________
