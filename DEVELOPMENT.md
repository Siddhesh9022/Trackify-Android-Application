# Trackify Flutter Mobile App - Development Guide

## Overview

This document provides comprehensive guidance for developing and maintaining the Trackify Flutter mobile app. This app mirrors the functionality of the React web frontend while sharing the same backend API.

## Architecture Overview

### Multi-Layer Architecture

```
┌─────────────────────────────────────────┐
│           Flutter UI Layer               │
│  (Screens, Widgets, Theme, Animations)  │
└────────────────┬────────────────────────┘
                 │
┌────────────────▼────────────────────────┐
│       State Management Layer             │
│  (AuthProvider, DashboardProvider)      │
└────────────────┬────────────────────────┘
                 │
┌────────────────▼────────────────────────┐
│        Service Layer                    │
│  (ApiService, Dio, Interceptors)       │
└────────────────┬────────────────────────┘
                 │
┌────────────────▼────────────────────────┐
│         Backend API (FastAPI)            │
│    (http://localhost:8000)              │
└──────────────────────────────────────────┘
```

## Development Workflow

### 1. Adding a New Feature

**Step 1: Define Data Model**
```dart
// In lib/models/app_models.dart
class NewFeature {
  final int id;
  final String name;
  // ...
  
  factory NewFeature.fromJson(Map<String, dynamic> json) {
    return NewFeature(
      id: json['id'],
      name: json['name'],
    );
  }
}
```

**Step 2: Add API Methods**
```dart
// In lib/services/api_service.dart
Future<List<NewFeature>> getNewFeatures() async {
  try {
    final response = await _dio.get('/new-features');
    return (response.data['features_list'] as List)
        .map((item) => NewFeature.fromJson(item))
        .toList();
  } catch (e) {
    rethrow;
  }
}
```

**Step 3: Add Provider Logic**
```dart
// In lib/providers/dashboard_provider.dart
class DashboardProvider extends ChangeNotifier {
  List<NewFeature> _newFeatures = [];
  
  List<NewFeature> get newFeatures => _newFeatures;
  
  Future<void> loadNewFeatures() async {
    try {
      _newFeatures = await _apiService.getNewFeatures();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }
}
```

**Step 4: Create UI Screens/Widgets**
```dart
// In lib/screens/new_feature_screen.dart
class NewFeatureScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardProvider>(
      builder: (context, provider, _) {
        return ListView.builder(
          itemCount: provider.newFeatures.length,
          itemBuilder: (context, index) {
            return NewFeatureItem(feature: provider.newFeatures[index]);
          },
        );
      },
    );
  }
}
```

### 2. Testing Your Feature

```dart
// Test data loading
await provider.loadNewFeatures();
expect(provider.newFeatures.isNotEmpty, true);

// Test error handling
try {
  await provider.addNewFeature(...);
} catch (e) {
  expect(provider.error, isNotNull);
}
```

## Common Development Tasks

### Adding a New Screen

1. Create screen file in `lib/screens/`
2. Use `StatefulWidget` or `StatelessWidget` as needed
3. Use `Consumer<Provider>` for reactive updates
4. Add navigation to main.dart or bottom navigation
5. Update theme if needed

### Adding Navigation

```dart
// Push new screen
Navigator.push(
  context,
  MaterialPageRoute(builder: (_) => NewScreen()),
);

// Pop current screen
Navigator.pop(context);

// Pop with result
Navigator.pop(context, result);
```

### Handling Forms

```dart
// Create controllers
late TextEditingController _controller;

@override
void initState() {
  super.initState();
  _controller = TextEditingController();
}

@override
void dispose() {
  _controller.dispose();
  super.dispose();
}

// Build input field
TextField(
  controller: _controller,
  decoration: InputDecoration(
    labelText: 'Field Label',
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
)
```

### Working with Dialogs

```dart
showDialog(
  context: context,
  builder: (context) => AlertDialog(
    title: const Text('Confirm'),
    content: const Text('Are you sure?'),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      TextButton(
        onPressed: () {
          Navigator.pop(context);
          _handleAction();
        },
        child: const Text('Confirm'),
      ),
    ],
  ),
);
```

## Best Practices

### State Management
- ✅ Use `Consumer` for widgets that need reactive updates
- ✅ Use `context.read()` in event handlers
- ✅ Call `notifyListeners()` after state changes
- ❌ Avoid storing mutable state in widgets directly
- ❌ Don't call `notifyListeners()` inside build methods

### Error Handling
- ✅ Always wrap API calls in try-catch
- ✅ Show user-friendly error messages
- ✅ Log errors for debugging
- ✅ Provide retry options when applicable
- ❌ Don't expose technical error details to users

### Performance
- ✅ Use `ListView.builder` for long lists
- ✅ Load data in parallel with `Future.wait()`
- ✅ Cache frequently accessed data
- ✅ Dispose resources in cleanup methods
- ❌ Don't rebuild entire widgets unnecessarily

### UI/UX
- ✅ Use Material Design 3 components
- ✅ Show loading indicators during API calls
- ✅ Display error messages clearly
- ✅ Provide haptic feedback for actions
- ✅ Use consistent spacing and colors

### Code Organization
- ✅ Keep files focused on single responsibility
- ✅ Use meaningful class and variable names
- ✅ Add comments for complex logic
- ✅ Extract reusable widgets
- ✅ Use constants for magic values

## Debugging Tips

### Enable Debug Logging
```dart
// In main.dart
if (kDebugMode) {
  print('Debug: User logged in');
}
```

### API Response Inspection
```dart
// In api_service.dart
print('Response: ${response.data}');
```

### Widget Tree Inspection
- Use Flutter DevTools: `flutter pub global run devtools`
- Check widget hierarchy and state

### Common Issues & Solutions

| Issue | Solution |
|-------|----------|
| Widget not rebuilding | Ensure `notifyListeners()` is called |
| API not called | Check network, base URL, interceptors |
| Null pointer exception | Use null-coalescing operator `??` |
| Image not loading | Check URL, use proper image widget |
| Performance lag | Use `ListView.builder`, reduce rebuilds |

## Testing

### Unit Testing
```dart
test('Provider adds expense', () async {
  final provider = DashboardProvider(mockApiService);
  await provider.addExpense(...);
  expect(provider.expenses.length, 1);
});
```

### Widget Testing
```dart
testWidgets('Expense list displays', (WidgetTester tester) async {
  await tester.pumpWidget(TestApp());
  expect(find.byType(ExpenseItem), findsWidgets);
});
```

### Integration Testing
```dart
testWidgets('Full login flow', (WidgetTester tester) async {
  await tester.pumpWidget(MyApp());
  await tester.enterText(find.byType(TextField).first, 'test@test.com');
  await tester.tap(find.byType(ElevatedButton));
  await tester.pumpAndSettle();
});
```

## Deployment

### Pre-Deployment Checklist
- [ ] All tests passing
- [ ] No console errors or warnings
- [ ] API URL configured for production
- [ ] Version bumped in pubspec.yaml
- [ ] App signed for Android
- [ ] Provisioning profiles updated for iOS
- [ ] No hardcoded credentials
- [ ] Performance optimized

### Building for Release

**Android:**
```bash
flutter build apk --release
# or
flutter build appbundle --release
```

**iOS:**
```bash
flutter build ios --release
```

## Performance Optimization

### Data Loading
```dart
// ✅ Load in parallel
Future.wait([
  apiService.getExpenses(),
  apiService.getIncome(),
  apiService.getBanks(),
])

// ❌ Avoid sequential loading
await apiService.getExpenses();
await apiService.getIncome();
await apiService.getBanks();
```

### List Rendering
```dart
// ✅ Use builder for large lists
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ItemWidget(items[index]),
)

// ❌ Avoid rendering all items at once
ListView(
  children: items.map((item) => ItemWidget(item)).toList(),
)
```

### Image Optimization
```dart
// ✅ Specify size and fit
Image.network(
  url,
  width: 100,
  height: 100,
  fit: BoxFit.cover,
)
```

## Version Control

### Commit Messages
```
feat: Add expense tracking
fix: Fix null pointer in provider
docs: Update README
refactor: Simplify API service
```

### Branch Strategy
```
main/master - Production code
develop - Development branch
feature/xxx - Feature branches
bugfix/xxx - Bug fix branches
```

## Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Language Guide](https://dart.dev/guides)
- [Provider Package](https://pub.dev/packages/provider)
- [Dio HTTP Client](https://pub.dev/packages/dio)
- [Material Design 3](https://m3.material.io/)

## Getting Help

1. Check Flutter documentation
2. Review existing code patterns
3. Search GitHub issues
4. Ask team members
5. Use Stack Overflow as last resort

## Code Review Checklist

Before submitting for review:
- [ ] Code follows project style
- [ ] No console errors/warnings
- [ ] Tests written and passing
- [ ] Performance considered
- [ ] Comments added for complex logic
- [ ] UI matches design
- [ ] Error handling implemented
- [ ] No hardcoded values

## Maintenance

### Regular Tasks
- Update dependencies monthly: `flutter pub upgrade`
- Run `flutter analyze` to check code quality
- Monitor crash reports and fix issues
- Review and optimize performance
- Update documentation as needed

### Breaking Changes
When updating dependencies that introduce breaking changes:
1. Read changelog carefully
2. Update code incrementally
3. Run full test suite
4. Update documentation
5. Communicate to team

---

**Last Updated**: January 2024  
**Maintained By**: Development Team  
**Questions?** Create an issue or ask on Slack
