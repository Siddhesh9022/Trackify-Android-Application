# Trackify Flutter Mobile App - Quick Start Guide

## 🚀 Getting Started in 5 Minutes

### Prerequisites
```bash
# Check installations
flutter --version      # Should be 3.0+
dart --version        # Should be 3.0+
```

### Installation

**Step 1: Install Dependencies**
```bash
cd Trackify
flutter pub get
```

**Step 2: Configure Backend URL (if needed)**
```dart
// In lib/services/api_service.dart
// Update if your backend is not on localhost:8000
final dio = Dio(BaseOptions(
  baseUrl: 'http://localhost:8000',  // Change this if needed
  timeout: const Duration(seconds: 30),
));
```

**Step 3: Run the App**
```bash
flutter run

# Or for specific device:
flutter run -d chrome           # Web (if enabled)
flutter run -d android          # Android emulator
flutter run -d ios              # iOS simulator
```

## 📱 App Walkthrough

### 1. Authentication
- Open app → See login screen
- **New user**: Tap "Sign Up" → Enter email/password → Sign up
- **Existing user**: Enter email/password → Login
- **Remember**: Check "Remember Me" to auto-login

### 2. Dashboard
After login, you'll see:
- **Month selector**: Navigate between months
- **Summary cards**: Total balance, income, expense
- **4 tabs**: Expenses, Income, Banks, Savings

### 3. Adding Transactions

**Add Expense:**
1. Tap FAB (+ button)
2. Enter amount, category, payment source
3. Tap "Add"
4. See in Expenses tab

**Add Income:**
1. Go to Income tab
2. Tap + or menu
3. Enter amount, source, date
4. Tap "Add"

**Add Bank:**
1. Go to Banks tab
2. Tap + or menu
3. Enter bank name, account number, balance
4. Tap "Add Bank"

**Add Saving:**
1. Go to Savings tab
2. Tap + or menu
3. Select type (General/SIP/FD/RD)
4. For SIP: Link to bank, set day (1-28)
5. Tap "Save"

### 4. Recording SIP Payment
1. Go to Savings tab
2. Find your SIP with linked bank
3. Tap card → "Record Payment" (if available)
4. Enter amount (auto-fills monthly contribution)
5. Tap "Record"
6. Bank balance updates automatically

## 🛠️ Common Tasks

### Change Backend URL
```dart
// lib/services/api_service.dart, line ~15
final dio = Dio(BaseOptions(
  baseUrl: 'http://your-api-url:8000',
));
```

### Add New Screen
1. Create file in `lib/screens/`
2. Create StatefulWidget or StatelessWidget
3. Use Consumer for state management
4. Add navigation in appropriate screen
5. Test on device/emulator

### Clear App Data
```bash
# Remove app data
flutter run --release   # Fresh install
```

### Debug Issues
```bash
# View logs
flutter logs

# Verbose output
flutter run -v

# Check code quality
flutter analyze

# Run tests
flutter test
```

## 📊 Project Structure Overview

```
Trackify/
├── lib/
│   ├── main.dart                  → App entry point
│   ├── models/app_models.dart     → Data classes
│   ├── services/api_service.dart  → API calls
│   ├── providers/                 → State management
│   ├── screens/                   → UI screens
│   ├── widgets/                   → Reusable widgets
│   └── theme/app_theme.dart      → Styling
├── pubspec.yaml                   → Dependencies
└── README.md                       → Full documentation
```

## 🔑 Key Files to Know

| File | Purpose |
|------|---------|
| `lib/main.dart` | App setup & routing |
| `lib/services/api_service.dart` | Backend API calls |
| `lib/providers/auth_provider.dart` | Login/Signup logic |
| `lib/providers/dashboard_provider.dart` | Dashboard state |
| `lib/screens/dashboard_screen.dart` | Main interface |
| `lib/theme/app_theme.dart` | Colors & styling |

## 🐛 Troubleshooting

| Problem | Solution |
|---------|----------|
| "Failed to connect to backend" | Check if `http://localhost:8000` is running |
| "Null pointer exception" | Check if required fields are filled |
| "Widget not updating" | Ensure `Consumer` or `context.read()` is used |
| "Build fails" | Run `flutter clean` then `flutter pub get` |
| "API call fails" | Check network, enable emulator internet |

## 📝 Making Your First Change

### Change App Color
```dart
// lib/theme/app_theme.dart, line ~3
static const Color primaryColor = Color(0xA855F7);  // Change this
```

### Add New Category
```dart
// In any form screen
final List<String> categories = [
  'Food',
  'Travel',
  // ... add new category here
];
```

### Add Placeholder Text
```dart
TextField(
  decoration: InputDecoration(
    hintText: 'Your text here',  // Change this
  ),
)
```

## 🎯 Next Steps

1. **Get familiar with code**: Open `lib/main.dart` and understand the flow
2. **Explore models**: Check `lib/models/app_models.dart` to see data structure
3. **Read providers**: Understanding state in `lib/providers/`
4. **Customize theme**: Modify colors in `lib/theme/app_theme.dart`
5. **Add features**: Follow patterns in existing screens

## 📚 Resources

- **Flutter Docs**: https://flutter.dev/docs
- **Dart Guide**: https://dart.dev/guides
- **Provider Package**: https://pub.dev/packages/provider
- **Material Design 3**: https://m3.material.io/

## 🤝 Getting Help

1. Check `README.md` for comprehensive docs
2. Review `DEVELOPMENT.md` for best practices
3. See `PROJECT_STRUCTURE.md` for architecture
4. Inspect similar screens for patterns
5. Use Flutter DevTools: `flutter pub global run devtools`

## ⚡ Performance Tips

- Use `ListView.builder` for long lists
- Load data in parallel with `Future.wait()`
- Dispose controllers in `dispose()` method
- Use `const` for constant widgets
- Clear cache when changing data heavily

## 🚀 Building for Release

**Android:**
```bash
flutter build apk --release
flutter build appbundle --release
```

**iOS:**
```bash
flutter build ios --release
```

**Web (if configured):**
```bash
flutter build web --release
```

## 📞 Support

Need help?
1. Check existing code patterns
2. Read error messages carefully
3. Use `flutter analyze` to find issues
4. Search Flutter documentation
5. Ask team members

---

**Happy coding! 🎉**

Start with running the app, then explore the code to understand the architecture. The best way to learn is by modifying small things and seeing the results.

**First task**: Change the app title from "Money Tracker" to your preferred name in `lib/main.dart`.
