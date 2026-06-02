# Quick Reference Guide

Quick copy-paste code snippets for common AutoRoute tasks.

## Creating a New Screen

### Step 1: Create Screen File
```dart
// File: lib/screens/feature/feature_screen.dart

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class FeatureScreen extends StatelessWidget {
 const FeatureScreen({Key? key}) : super(key: key);

 @override
 Widget build(BuildContext context) {
 return Scaffold(
 appBar: AppBar(title: const Text('Feature')),
 body: Center(
 child: ElevatedButton(
 onPressed: () => context.router.pop(),
 child: const Text('Go Back'),
 ),
 ),
 );
 }
}
```

### Step 2: Add to Router
```dart
// In app_router.dart
@override
List<AutoRoute> get routes => [
 AutoRoute(
 page: FeatureRoute.page,
 ),
 // ... other routes
];
```

### Step 3: Generate Routes
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Screen with Parameters

### Define Screen
```dart
@RoutePage()
class ItemDetailScreen extends StatelessWidget {
 final int itemId;
 final String itemName;

 const ItemDetailScreen({
 Key? key,
 required this.itemId,
 required this.itemName,
 }) : super(key: key);

 @override
 Widget build(BuildContext context) {
 return Scaffold(
 appBar: AppBar(title: Text(itemName)),
 body: Center(child: Text('Item ID: $itemId')),
 );
 }
}
```

### Navigate with Parameters
```dart
// Pass parameters
context.router.push(
 ItemDetailRoute(itemId: 42, itemName: 'Product Name'),
);

// Retrieve with Future
final result = await context.router.push<ItemResult>(
 ItemDetailRoute(itemId: 42),
);
```

## Navigation Patterns

### Simple Navigation
```dart
// Push (add to stack)
context.router.push(const NextRoute());

// Pop (remove from stack)
context.router.pop();
context.router.pop<String>('return value');
```

### Tab Navigation
```dart
// In AutoTabsScaffold bottomNavigationBuilder
BottomNavigationBar(
 currentIndex: tabsRouter.activeIndex,
 onTap: tabsRouter.setActiveIndex, // Switch tabs
 items: const [
 BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
 BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
 ],
)
```

### Authentication Flow
```dart
// After Login
Future<void> handleLogin() async {
 final success = await authService.login(email, password);
 if (success) {
 context.router.replaceAll([const MainRoute()]);
 }
}

// On Logout
Future<void> handleLogout() async {
 await authService.logout();
 context.router.replaceAll([const LoginRoute()]);
}
```

### Deep Linking
```dart
// Navigate multiple levels deep
Future<void> handleDeepLink(String url) async {
 // Example: /products/123/details
 context.router.replaceAll([
 const MainRoute(),
 const ProductsTabRoute(),
 ProductDetailRoute(productId: 123),
 ]);
}
```

## Creating Nested Routes

### Structure: Tab with Nested Routes
```dart
// app_router.dart
AutoRoute(
 page: FeatureTabRoute.page, // Container
 children: [
 AutoRoute(page: FeatureRoute.page, initial: true), // Initial screen
 AutoRoute(page: FeatureDetailRoute.page), // Nested screen
 ],
)
```

### Tab Container (Wrapper)
```dart
// lib/screens/feature/feature_tab_page.dart
@RoutePage()
class FeatureTabPage extends StatelessWidget {
 @override
 Widget build(BuildContext context) {
 return const AutoRouter(); // Renders nested routes
 }
}
```

### Tab Parent Shell
```dart
// lib/screens/main/main_shell.dart
@RoutePage()
class MainPage extends StatefulWidget {
 @override
 Widget build(BuildContext context) {
 return AutoTabsScaffold(
 routes: const [], // Handled by route config
 bottomNavigationBuilder: (_, tabsRouter) {
 return BottomNavigationBar(
 currentIndex: tabsRouter.activeIndex,
 onTap: tabsRouter.setActiveIndex,
 items: const [
 BottomNavigationBarItem(
 icon: Icon(Icons.home),
 label: 'Home',
 ),
 BottomNavigationBarItem(
 icon: Icon(Icons.more),
 label: 'More',
 ),
 ],
 );
 },
 );
 }
}
```

## Guards (Route Protection)

### Define Guard
```dart
// lib/router/guards.dart
class AuthGuard extends AutoRouteGuard {
 @override
 void onNavigation(NavigationResolver resolver, dynamic args) {
 if (authService.isAuthenticated) {
 resolver.next();
 } else {
 resolver.redirect(const LoginRoute());
 }
 }
}

class AdminGuard extends AutoRouteGuard {
 @override
 void onNavigation(NavigationResolver resolver, dynamic args) {
 if (authService.isAdmin) {
 resolver.next();
 } else {
 resolver.redirect(const AccessDeniedRoute());
 }
 }
}
```

### Apply Guard
```dart
AutoRoute(
 page: AdminPanelRoute.page,
 guards: [AuthGuard(), AdminGuard()],
)
```

## Service Locator Setup

### Initialize in main()
```dart
final getIt = GetIt.instance;

void setupServiceLocator() {
 // Register services
 getIt.registerSingleton<AuthService>(AuthService());
 getIt.registerSingleton<AppRouter>(AppRouter());
 getIt.registerSingleton<UserRepository>(UserRepository());
}

void main() {
 setupServiceLocator();
 runApp(const MyApp());
}
```

### Use in App
```dart
class MyApp extends StatelessWidget {
 @override
 Widget build(BuildContext context) {
 return MaterialApp.router(
 routerDelegate: getIt<AppRouter>().delegate(),
 routeInformationParser: getIt<AppRouter>().defaultRouteParser(),
 );
 }
}
```

### Use in Widgets
```dart
class MyWidget extends StatelessWidget {
 final authService = getIt<AuthService>();
 final router = getIt<AppRouter>();

 @override
 Widget build(BuildContext context) {
 return Text(authService.currentUser?.name ?? 'Guest');
 }
}
```

## Model & Service Example

### User Model
```dart
class User {
 final String id;
 final String email;
 final String name;

 User({
 required this.id,
 required this.email,
 required this.name,
 });
}
```

### Auth Service
```dart
class AuthService {
 User? _currentUser;
 bool _isAuthenticated = false;

 bool get isAuthenticated => _isAuthenticated;
 User? get currentUser => _currentUser;

 Future<bool> login(String email, String password) async {
 // Call backend API
 // _currentUser = await api.login(email, password);
 _isAuthenticated = true;
 return true;
 }

 Future<void> logout() async {
 _currentUser = null;
 _isAuthenticated = false;
 }
}
```

## Testing Routes

### Basic Navigation Test
```dart
testWidgets('Navigate to home screen', (tester) async {
 final appRouter = AppRouter();

 await tester.pumpWidget(
 MaterialApp.router(
 routerDelegate: appRouter.delegate(),
 routeInformationParser: appRouter.defaultRouteParser(),
 ),
 );

 appRouter.push(const HomeRoute());
 await tester.pumpAndSettle();

 expect(find.byType(HomeScreen), findsOneWidget);
});
```

### Tab Navigation Test
```dart
testWidgets('Switch tabs', (tester) async {
 final appRouter = AppRouter();

 await tester.pumpWidget(MyApp());

 // Tap search tab
 await tester.tap(find.byIcon(Icons.search));
 await tester.pumpAndSettle();

 expect(find.byType(SearchScreen), findsOneWidget);
});
```

## Common Error Solutions

### Error: "The imported library can't have a part-of directive"
**Solution**: Import `app_router.dart` not `app_router.gr.dart`
```dart
// Wrong
import 'package:app/router/app_router.gr.dart';

// Correct
import 'package:app/router/app_router.dart';
```

### Error: "Route not found"
**Solution**: Regenerate code and check route names
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Error: "The constructor being called isn't a const constructor"
**Solution**: Remove `const` from routes with parameters
```dart
// Wrong
context.router.push(const ItemRoute(id: 123));

// Correct
context.router.push(ItemRoute(id: 123));
```

### Error: "Undefined class 'Key'"
**Solution**: Add Flutter imports to router
```dart
import 'package:flutter/material.dart'; // Add this
```

## Performance Tips

### Lazy Load Routes
```dart
// Don't pre-load all screens
// Let AutoRoute handle lazy loading automatically
```

### Limit Nesting Depth
```dart
// Good: 3 levels (route → tab → screen)
Main → Home Tab → Details

// Consider: 5+ levels may impact performance
App → Nav → Tab → Feature → Detail → SubDetail
```

### Use const Constructors
```dart
// Helps with performance
@RoutePage()
class HomeScreen extends StatelessWidget {
 const HomeScreen(); // Const constructor
}
```

## Useful Commands

```bash
# Generate routes once
flutter pub run build_runner build

# Generate with conflict resolution
flutter pub run build_runner build --delete-conflicting-outputs

# Watch for changes and regenerate
flutter pub run build_runner watch

# Clean generated files
flutter pub run build_runner clean

# Get dependencies
flutter pub get

# Analyze code
dart analyze

# Format code
dart format lib/

# Run tests
flutter test
```

## File Template: New Screen

Save this as a snippet in your IDE:

```dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class [ScreenName] extends StatelessWidget {
 const [ScreenName]({Key? key}) : super(key: key);

 @override
 Widget build(BuildContext context) {
 return Scaffold(
 appBar: AppBar(title: const Text('[Title]')),
 body: Center(
 child: Column(
 mainAxisAlignment: MainAxisAlignment.center,
 children: [
 const Text('[Content]'),
 ElevatedButton(
 onPressed: () => context.router.pop(),
 child: const Text('Go Back'),
 ),
 ],
 ),
 ),
 );
 }
}
```

## File Template: New Tab

```dart
// Tab wrapper page
@RoutePage()
class [FeatureName]TabPage extends StatelessWidget {
 @override
 Widget build(BuildContext context) {
 return const AutoRouter();
 }
}

// Router configuration
AutoRoute(
 page: [FeatureName]TabRoute.page,
 children: [
 AutoRoute(page: [FeatureName]Route.page, initial: true),
 // Add more nested routes as needed
 ],
)
```

## Debugging Checklist

- [ ] Added `@RoutePage()` to all screens
- [ ] Regenerated routes: `flutter pub run build_runner build`
- [ ] Imported `app_router.dart` not `.gr.dart`
- [ ] Used correct route names (check generated file)
- [ ] Removed `const` from routes with parameters
- [ ] Set `initial: true` for default screens per level
- [ ] Applied guards correctly
- [ ] Service locator initialized in main()
- [ ] Tested on target platform (web/mobile)