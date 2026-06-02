# AutoRoute Nested Routing Demo

Comprehensive Flutter application demonstrating advanced navigation concepts using the **AutoRoute** package with nested routing, tabs, and modular architecture.

## Overview

This project is a complete example of how to structure a Flutter application with:
- **Authentication Flow** (Login/Register screens)
- **Tabbed Navigation** with bottom navigation bar
- **Nested Routing** - each tab maintains its own navigation stack
- **Route Guards** - authentication verification
- **Deep Linking** - direct navigation to specific screens
- **Service Locator** pattern using GetIt
- **Separation of Concerns** - modular route configuration

## Architecture

### Directory Structure

```
lib/
 main.dart # App entry point, router setup
 models/
 user.dart # User data model
 services/
 auth_service.dart # Authentication logic
 router/
 app_router.dart # Main router configuration (root)
 app_router.gr.dart # Generated code (auto-generated)
 screens/
 auth/
 login_screen.dart
 register_screen.dart
 home/
 home_screen.dart # Home Tab root
 details_screen.dart # Nested in Home Tab
 search/
 search_screen.dart # Search Tab root
 search_result_screen.dart # Nested in Search Tab
 profile/
 profile_screen.dart # Profile Tab root
 edit_profile_screen.dart # Nested in Profile Tab
 main/
 main_shell.dart # MainPage with tabs
 tab_pages.dart # Tab wrapper pages
 widgets/
 (reusable UI components)
```

## Navigation Flow

```
Login/Register (Auth Flow)
 ↓
 → MainPage (TabsRouter)
 → HomeTab (AutoRouter)
 → HomeScreen (initial)
 → DetailsScreen (nested)

 → SearchTab (AutoRouter)
 → SearchScreen (initial)
 → SearchResultScreen (nested)

 → ProfileTab (AutoRouter)
 → ProfileScreen (initial)
 → EditProfileScreen (nested)
```

## Key Concepts Explained

### 1. **Nested Routes**
Each tab in the main app has its own independent navigation stack. Navigation within one tab doesn't affect the others.

```dart
AutoRoute(
 page: HomeTabRoute.page,
 children: [
 AutoRoute(page: HomeRoute.page, initial: true),
 AutoRoute(page: DetailsRoute.page),
 ],
)
```

### 2. **AutoTabsScaffold**
Manages the bottom navigation bar and switches between tab routes while maintaining separate navigation stacks.

```dart
AutoTabsScaffold(
 routes: const [], // Populated by nested routes config
 bottomNavigationBuilder: (_, tabsRouter) {
 return BottomNavigationBar(
 currentIndex: tabsRouter.activeIndex,
 onTap: tabsRouter.setActiveIndex,
 // ...
 );
 },
)
```

### 3. **RouterOutlet vs AutoRouter**
- **RouterOutlet**: Container that renders pages for a specific navigation route
- **AutoRouter**: Full-featured router that handles navigation within its scope
- Tab pages use `AutoRouter()` to render their nested routes

### 4. **Route Stack Independence**
Each tab maintains its own stack:
```
Home Tab Stack: [Home] → [Details]
Search Tab Stack: [Search] → [Results]
Profile Tab Stack: [Profile] → [EditProfile]
```
Switching tabs doesn't reset the other tab's stack.

### 5. **Service Locator Pattern**
Using GetIt for dependency injection:

```dart
final getIt = GetIt.instance;

void setupServiceLocator() {
 getIt.registerSingleton<AuthService>(AuthService());
 getIt.registerSingleton<AppRouter>(AppRouter());
}

// Usage: getIt<AppRouter>().delegate()
```

## Authentication Flow

### 1. Initial State
- App starts at `LoginRoute` (initial: true in router config)
- User can navigate to `RegisterRoute`

### 2. After Authentication
```dart
// On successful login/register
context.router.replaceAll([const MainRoute()]);
```
Replaces entire navigation stack with MainPage, preventing back navigation to login.

### 3. Logout
```dart
await AuthService().logout();
context.router.replaceAll([const LoginRoute()]);
```
Returns user to login screen and clears the navigation stack.

## Tab Navigation Implementation

### Main Shell (MainPage)
```dart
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
 );
 },
 );
 }
}
```

### Tab Wrappers
Each tab is wrapped in a page that contains `AutoRouter()`:
```dart
@RoutePage()
class HomeTabPage extends StatelessWidget {
 @override
 Widget build(BuildContext context) {
 return const AutoRouter(); // Renders nested routes
 }
}
```

## Route Generation

### Generate Routes
```bash
flutter pub run build_runner build
# or with conflict resolution:
flutter pub run build_runner build --delete-conflicting-outputs
```

### Watch for Changes
```bash
flutter pub run build_runner watch
```

This generates `app_router.gr.dart` with all route classes and configuration.

## Available Routes

### Auth Routes
- `LoginRoute` - Login screen
- `RegisterRoute` - Registration screen

### Main Routes (with Tabs)
- `MainRoute` - Main shell with tabs
 - `HomeTabRoute` - Home tab
 - `HomeRoute` - Home screen (initial)
 - `DetailsRoute` - Details screen
 - `SearchTabRoute` - Search tab
 - `SearchRoute` - Search screen (initial)
 - `SearchResultRoute(query: String)` - Results screen with parameter
 - `ProfileTabRoute` - Profile tab
 - `ProfileRoute` - Profile screen (initial)
 - `EditProfileRoute` - Edit profile screen

## Navigation Examples

### Simple Navigation
```dart
// Navigate to next screen in current tab
context.router.push(DetailsRoute());

// Go back
context.router.pop();
```

### Tab Navigation
```dart
// Switch to Search tab (handled by BottomNavigationBar tap)
tabsRouter.setActiveIndex(1);
```

### Navigation with Parameters
```dart
// Pass data to screen
context.router.push(
 SearchResultRoute(query: 'flutter'),
);
```

### Replace All (Reset Stack)
```dart
// Replace entire stack (used after login/logout)
context.router.replaceAll([const MainRoute()]);
```

### Deep Linking
```dart
// Direct navigation to nested screen
context.router.pushAll([
 const MainRoute(),
 const SearchTabRoute(),
 SearchResultRoute(query: 'nested routing'),
]);
```

## Guards (AuthGuard)

Basic guard implementation for protecting routes:

```dart
class AuthGuard extends AutoRouteGuard {
 @override
 void onNavigation(NavigationResolver resolver, dynamic args) {
 if (AuthService().isAuthenticated) {
 resolver.next();
 } else {
 resolver.redirect(const LoginRoute());
 }
 }
}
```

Can be applied to routes:
```dart
AutoRoute(
 page: MainRoute.page,
 guards: [AuthGuard()],
 // ...
)
```

## Problems Encountered & Solutions

### Problem 1: Route Classes Not Found
**Issue**: Compiler couldn't find generated route classes
**Solution**:
- Added imports of `app_router.dart` in screens that use route classes
- Ensured the `.gr.dart` file is properly generated and imported via `part` directive

### Problem 2: Path Invalid Characters
**Issue**: Flutter rejected path with comma and spaces
**Solution**: Moved project to path without special characters

### Problem 3: Non-const Route Constructors
**Issue**: Some routes with optional parameters aren't const
**Solution**: Removed `const` keyword from route instantiation

```dart
// Before (Error):
context.router.push(const DetailsRoute())

// After (Correct):
context.router.push(DetailsRoute())
```

### Problem 4: Key Class Not Found in Generated Code
**Issue**: Generated code referenced `Key` but flutter/material wasn't imported
**Solution**: Added `import 'package:flutter/material.dart';` to `app_router.dart`

## Dependencies

```yaml
dependencies:
 flutter:
 sdk: flutter
 auto_route: ^8.3.0
 get_it: ^7.6.0

dev_dependencies:
 flutter_test:
 sdk: flutter
 auto_route_generator: ^8.1.0
 build_runner: ^2.4.13
```

## Learning Outcomes

After completing this project, you understand:

1. How AutoRoute works - configuration, generation, annotations
2. Difference between regular and nested routes
3. RouterOutlet / AutoRouter / StackRouter concepts
4. Managing independent navigation stacks within tabs
5. AutoTabsRouter for bottom navigation
6. Guard implementation for route protection
7. Deep linking to nested screens
8. Service locator pattern with GetIt
9. Best practices for modular route organization
10. Back navigation handling in complex structures

## Best Practices Applied

1. **Modular Structure** - Separate screens by feature
2. **Route Configuration** - Centralized in `app_router.dart`
3. **Code Generation** - Let AutoRoute handle route generation
4. **Dependency Injection** - Use GetIt for service management
5. **Type Safety** - Use generated route classes, not strings
6. **State Management** - AuthService for app state
7. **Navigation Flow** - Clear, predictable navigation patterns
8. **Error Handling** - Proper async/await in auth operations
9. **Documentation** - Self-documenting code with clear naming
10. **Separation of Concerns** - Business logic separate from UI

## Running the App

### Web (Chrome)
```bash
flutter run -d chrome
```

### Android Emulator
```bash
flutter run -d emulator-5554
```

### iOS Simulator
```bash
flutter run -d iphone
```

### Watch for Hot Reload
Once running, press `r` in the terminal to hot reload.

## Resources

- [AutoRoute Documentation](https://autoroute.vercel.app/)
- [Flutter Navigation Docs](https://flutter.dev/docs/development/ui/navigation)
- [GetIt Package](https://pub.dev/packages/get_it)
- [Service Locator Pattern](https://en.wikipedia.org/wiki/Service_locator_pattern)

## Notes

- The authentication in this demo is simulated (no real backend)
- All data is stored in memory and will be lost on app restart
- For production, integrate with a real authentication service
- Consider using state management (Riverpod, BLoC, Provider) for larger apps
- Implement proper error handling and user feedback
- Add tests for router configuration and navigation flows

---

**Created**: June 2026
**Flutter Version**: 3.11+
**Dart Version**: 3.4+