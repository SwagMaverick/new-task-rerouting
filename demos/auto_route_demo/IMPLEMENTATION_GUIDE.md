# AutoRoute Implementation Guide

This document provides a deep dive into the implementation of nested routing using AutoRoute in this project.

## Core Router Configuration

### File: `lib/router/app_router.dart`

```dart
@AutoRouterConfig(replaceInRouteName: 'Screen|Page|Route,Route')
class AppRouter extends _$AppRouter {
 @override
 List<AutoRoute> get routes => [
 // Root level routes
 AutoRoute(page: LoginRoute.page, initial: true),
 AutoRoute(page: RegisterRoute.page),
 AutoRoute(page: MainRoute.page, children: [...]),
 ];
}
```

### Key Configuration Points

1. **`@AutoRouterConfig`** - Annotation that triggers code generation
 - `replaceInRouteName`: Removes 'Screen|Page|Route' from class names and appends 'Route'
 - Example: `LoginScreen` → `LoginRoute`, `HomeTabPage` → `HomeTabRoute`

2. **`initial: true`** - Marks the initial route (LoginRoute)
 - App starts here on first launch
 - Used for deep linking when initial route is not specified

3. **`children`** - Defines nested routes within a parent route
 - Only available for routes that render child routes
 - Each child has its own navigation stack

## Nested Route Structure

### Three-Level Hierarchy

```dart
MainRoute (parent)
 HomeTabRoute (child 1 - level 2)
 HomeRoute (grandchild - level 3, initial: true)
 DetailsRoute (grandchild - level 3)

 SearchTabRoute (child 2 - level 2)
 SearchRoute (grandchild - level 3, initial: true)
 SearchResultRoute (grandchild - level 3)

 ProfileTabRoute (child 3 - level 2)
 ProfileRoute (grandchild - level 3, initial: true)
 EditProfileRoute (grandchild - level 3)
```

## Stack Management

### Understanding Navigation Stacks

When you have nested routes, **each level manages its own stack**:

```
Main Router Stack:
 [MainRoute]
 |
 Home Tab Stack: [HomeRoute] → [DetailsRoute]
 Search Tab Stack: [SearchRoute]
 Profile Tab Stack: [ProfileRoute]
```

### Key Property: `initial: true`

Marks the initial screen for each nested level:
- `HomeRoute` is initial in HomeTab → shows when HomeTab is first accessed
- `SearchRoute` is initial in SearchTab → shows when SearchTab is first accessed
- Only one child per parent should have `initial: true`

## Screen Implementation Patterns

### Regular Screen (Leaf)
```dart
@RoutePage()
class DetailsScreen extends StatelessWidget {
 const DetailsScreen({Key? key}) : super(key: key);

 @override
 Widget build(BuildContext context) => Scaffold(...);
}
```

### Container Screen (Tab Wrapper)
```dart
@RoutePage()
class HomeTabPage extends StatelessWidget {
 @override
 Widget build(BuildContext context) {
 return const AutoRouter(); // Renders child routes
 }
}
```

### Shell with AutoTabsScaffold
```dart
@RoutePage()
class MainPage extends StatefulWidget {
 @override
 Widget build(BuildContext context) {
 return AutoTabsScaffold(
 routes: const [], // Routes from nested config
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

## Navigation Patterns

### Pattern 1: Push (Add to Stack)
```dart
context.router.push(DetailsRoute());
```
- Adds route to current tab's stack
- User can pop back to previous screen
- Stack: `[Home] → [Details]`

### Pattern 2: Replace (Replace Top)
```dart
context.router.replace(DetailsRoute());
```
- Replaces current screen in stack
- Back button pops to screen before the replaced one
- Stack: `[Home] → [Details]` (not `[Home] → [Prev] → [Details]`)

### Pattern 3: ReplaceAll (Clear Stack)
```dart
context.router.replaceAll([const MainRoute()]);
```
- Clears entire navigation stack
- Used after authentication (prevents back to login)
- Resets all tabs to initial states

### Pattern 4: PushAll (Deep Link)
```dart
context.router.pushAll([
 const MainRoute(),
 const SearchTabRoute(),
 SearchResultRoute(query: 'flutter'),
]);
```
- Navigate multiple levels deep in one operation
- Useful for deep linking from notifications or URLs
- Builds stack: `MainRoute → SearchTabRoute → SearchResultRoute`

## Generated Code Structure

### Route Classes (Generated in `app_router.gr.dart`)

Each screen with `@RoutePage()` generates a route class:

```dart
class HomeRoute extends PageRouteInfo<void> {
 const HomeRoute({List<PageRouteInfo>? children})
 : super(
 HomeRoute.name,
 initialChildren: children,
 );

 static const String name = 'HomeRoute';
 static const PageInfo<void> page = PageInfo<void>(name);
}
```

### Route Args Classes (For Screens with Parameters)

```dart
class DetailsRouteArgs {
 const DetailsRouteArgs({
 this.key,
 this.details,
 });

 final Key? key;
 final String? details;
}

class DetailsRoute extends PageRouteInfo<DetailsRouteArgs> {
 DetailsRoute({
 Key? key,
 String? details,
 List<PageRouteInfo>? children,
 }) : super(
 DetailsRoute.name,
 args: DetailsRouteArgs(
 key: key,
 details: details,
 ),
 initialChildren: children,
 );
}
```

## Advanced Concepts

### Guard Implementation

Guards intercept navigation to protect routes:

```dart
class AuthGuard extends AutoRouteGuard {
 @override
 void onNavigation(NavigationResolver resolver, dynamic args) {
 if (AuthService().isAuthenticated) {
 resolver.next(); // Allow navigation
 } else {
 resolver.redirect(const LoginRoute()); // Block & redirect
 }
 }
}

// Apply guard to route:
AutoRoute(page: MainRoute.page, guards: [AuthGuard()], ...)
```

### Deep Linking

Navigate directly to nested screens:

```dart
// From URL or notification
void handleDeepLink(String deepLink) {
 if (deepLink == '/search-results?q=flutter') {
 context.router.replaceAll([
 const MainRoute(),
 const SearchTabRoute(),
 SearchResultRoute(query: 'flutter'),
 ]);
 }
}
```

### Tab Router Management

Access tab router to programmatically switch tabs:

```dart
@override
Widget build(BuildContext context) {
 return AutoTabsScaffold(
 routes: const [],
 bottomNavigationBuilder: (_, tabsRouter) {
 return IconButton(
 onPressed: () => tabsRouter.setActiveIndex(2), // Switch to Profile
 icon: const Icon(Icons.person),
 );
 },
 );
}
```

## Common Pitfalls & Solutions

### Pitfall 1: Using String-Based Navigation
```dart
// Bad
context.router.navigateTo('/home/details');

// Good
context.router.push(DetailsRoute());
```
**Why**: Type-safe route classes are generated; use them!

### Pitfall 2: Not Removing `const` from Non-Const Routes
```dart
// Bad (compile error)
context.router.push(const SearchResultRoute(query: 'flutter'));

// Good
context.router.push(SearchResultRoute(query: 'flutter'));
```
**Why**: Routes with parameters can't be const

### Pitfall 3: Incorrect Initial Route
```dart
// Bad (multiple initial: true)
AutoRoute(page: HomeRoute.page, initial: true),
AutoRoute(page: DetailsRoute.page, initial: true),

// Good (only one initial: true per parent)
AutoRoute(page: HomeRoute.page, initial: true),
AutoRoute(page: DetailsRoute.page),
```
**Why**: Only one initial route per navigation level

### Pitfall 4: Forgetting `@RoutePage()` Annotation
```dart
// Bad (not generated)
class HomeScreen extends StatelessWidget { ... }

// Good
@RoutePage()
class HomeScreen extends StatelessWidget { ... }
```
**Why**: Annotation triggers code generation

### Pitfall 5: Not Rebuilding After Changes
```bash
# App crashes after modifying routes
flutter run

# Rebuild generated code first
flutter pub run build_runner build
flutter run
```
**Why**: Code generation needs to happen before compilation

## Best Practices

### 1. One Route Per Screen
```dart
// Each screen gets exactly one @RoutePage()
@RoutePage()
class ProfileScreen extends StatelessWidget { ... }

@RoutePage()
class EditProfileScreen extends StatelessWidget { ... }
```

### 2. Organize Routes by Feature
```
routes/
 auth_routes.dart // Auth module routes
 home_routes.dart // Home module routes
 search_routes.dart // Search module routes
 profile_routes.dart // Profile module routes
```

### 3. Keep Screens Thin
Screens should only handle navigation, not business logic:
```dart
@RoutePage()
class LoginScreen extends StatelessWidget {
 @override
 Widget build(BuildContext context) {
 return LoginView(
 onLoginSuccess: () => context.router.replaceAll([const MainRoute()]),
 onRegisterTap: () => context.router.push(const RegisterRoute()),
 );
 }
}
```

### 4. Use Service Locator for Dependencies
```dart
final authService = getIt<AuthService>();
final router = getIt<AppRouter>();

// Instead of creating instances everywhere
// Centralize in main() or setupServiceLocator()
```

### 5. Clear Navigation History When Needed
```dart
// After logout
context.router.replaceAll([const LoginRoute()]);

// After successful authentication
context.router.replaceAll([const MainRoute()]);
```

## Testing Routes

```dart
testWidgets('Navigation test', (tester) async {
 await tester.pumpWidget(
 MaterialApp.router(
 routerDelegate: appRouter.delegate(),
 routeInformationParser: appRouter.defaultRouteParser(),
 ),
 );

 // Navigate
 appRouter.push(const LoginRoute());
 await tester.pumpAndSettle();

 // Verify
 expect(find.byType(LoginScreen), findsOneWidget);
});
```

## Debugging Tips

### Enable Debug Logging
```dart
@override
List<AutoRoute> get routes => [
 // Routes with debugging
];
```

### Use Browser DevTools
When running on web:
1. Open Chrome DevTools (F12)
2. Check Console for navigation events
3. Use Flutter DevTools for widget tree inspection

### Print Router State
```dart
// In your app
onNavigate: (route) => print('Navigated to: $route'),
```

## Performance Considerations

1. **Stack Size**: Deep nesting (5+ levels) can impact performance
2. **Memory**: Each tab maintains its own widget tree
3. **Code Size**: Generated code increases APK/IPA size
 - Use tree-shaking: `flutter build apk --split-per-abi`

## Migration Guide (From Older Versions)

If upgrading from AutoRoute 7.x to 8.x:
1. Update dependencies in pubspec.yaml
2. Update route configurations (syntax remains mostly same)
3. Regenerate routes: `flutter pub run build_runner build --delete-conflicting-outputs`
4. Test navigation thoroughly