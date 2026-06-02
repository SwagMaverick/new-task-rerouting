// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

abstract class _$AppRouter extends RootStackRouter {
 // ignore: unused_element
 _$AppRouter({super.navigatorKey});

 @override
 final Map<String, PageFactory> pagesMap = {
 DetailsRoute.name: (routeData) {
 final args = routeData.argsAs<DetailsRouteArgs>(
 orElse: () => const DetailsRouteArgs());
 return AutoRoutePage<dynamic>(
 routeData: routeData,
 child: DetailsScreen(
 key: args.key,
 details: args.details,
 ),
 );
 },
 EditProfileRoute.name: (routeData) {
 return AutoRoutePage<dynamic>(
 routeData: routeData,
 child: const EditProfileScreen(),
 );
 },
 HomeRoute.name: (routeData) {
 return AutoRoutePage<dynamic>(
 routeData: routeData,
 child: const HomeScreen(),
 );
 },
 HomeTabRoute.name: (routeData) {
 return AutoRoutePage<dynamic>(
 routeData: routeData,
 child: const HomeTabPage(),
 );
 },
 LoginRoute.name: (routeData) {
 return AutoRoutePage<dynamic>(
 routeData: routeData,
 child: const LoginScreen(),
 );
 },
 MainRoute.name: (routeData) {
 return AutoRoutePage<dynamic>(
 routeData: routeData,
 child: const MainPage(),
 );
 },
 ProfileRoute.name: (routeData) {
 return AutoRoutePage<dynamic>(
 routeData: routeData,
 child: const ProfileScreen(),
 );
 },
 ProfileTabRoute.name: (routeData) {
 return AutoRoutePage<dynamic>(
 routeData: routeData,
 child: const ProfileTabPage(),
 );
 },
 RegisterRoute.name: (routeData) {
 return AutoRoutePage<dynamic>(
 routeData: routeData,
 child: const RegisterScreen(),
 );
 },
 SearchResultRoute.name: (routeData) {
 final args = routeData.argsAs<SearchResultRouteArgs>();
 return AutoRoutePage<dynamic>(
 routeData: routeData,
 child: SearchResultScreen(
 key: args.key,
 query: args.query,
 ),
 );
 },
 SearchRoute.name: (routeData) {
 return AutoRoutePage<dynamic>(
 routeData: routeData,
 child: const SearchScreen(),
 );
 },
 SearchTabRoute.name: (routeData) {
 return AutoRoutePage<dynamic>(
 routeData: routeData,
 child: const SearchTabPage(),
 );
 },
 };
}

/// generated route for
/// [DetailsScreen]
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

 static const String name = 'DetailsRoute';

 static const PageInfo<DetailsRouteArgs> page =
 PageInfo<DetailsRouteArgs>(name);
}

class DetailsRouteArgs {
 const DetailsRouteArgs({
 this.key,
 this.details,
 });

 final Key? key;

 final String? details;

 @override
 String toString() {
 return 'DetailsRouteArgs{key: $key, details: $details}';
 }
}

/// generated route for
/// [EditProfileScreen]
class EditProfileRoute extends PageRouteInfo<void> {
 const EditProfileRoute({List<PageRouteInfo>? children})
 : super(
 EditProfileRoute.name,
 initialChildren: children,
 );

 static const String name = 'EditProfileRoute';

 static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [HomeScreen]
class HomeRoute extends PageRouteInfo<void> {
 const HomeRoute({List<PageRouteInfo>? children})
 : super(
 HomeRoute.name,
 initialChildren: children,
 );

 static const String name = 'HomeRoute';

 static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [HomeTabPage]
class HomeTabRoute extends PageRouteInfo<void> {
 const HomeTabRoute({List<PageRouteInfo>? children})
 : super(
 HomeTabRoute.name,
 initialChildren: children,
 );

 static const String name = 'HomeTabRoute';

 static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [LoginScreen]
class LoginRoute extends PageRouteInfo<void> {
 const LoginRoute({List<PageRouteInfo>? children})
 : super(
 LoginRoute.name,
 initialChildren: children,
 );

 static const String name = 'LoginRoute';

 static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [MainPage]
class MainRoute extends PageRouteInfo<void> {
 const MainRoute({List<PageRouteInfo>? children})
 : super(
 MainRoute.name,
 initialChildren: children,
 );

 static const String name = 'MainRoute';

 static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [ProfileScreen]
class ProfileRoute extends PageRouteInfo<void> {
 const ProfileRoute({List<PageRouteInfo>? children})
 : super(
 ProfileRoute.name,
 initialChildren: children,
 );

 static const String name = 'ProfileRoute';

 static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [ProfileTabPage]
class ProfileTabRoute extends PageRouteInfo<void> {
 const ProfileTabRoute({List<PageRouteInfo>? children})
 : super(
 ProfileTabRoute.name,
 initialChildren: children,
 );

 static const String name = 'ProfileTabRoute';

 static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [RegisterScreen]
class RegisterRoute extends PageRouteInfo<void> {
 const RegisterRoute({List<PageRouteInfo>? children})
 : super(
 RegisterRoute.name,
 initialChildren: children,
 );

 static const String name = 'RegisterRoute';

 static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [SearchResultScreen]
class SearchResultRoute extends PageRouteInfo<SearchResultRouteArgs> {
 SearchResultRoute({
 Key? key,
 required String query,
 List<PageRouteInfo>? children,
 }) : super(
 SearchResultRoute.name,
 args: SearchResultRouteArgs(
 key: key,
 query: query,
 ),
 initialChildren: children,
 );

 static const String name = 'SearchResultRoute';

 static const PageInfo<SearchResultRouteArgs> page =
 PageInfo<SearchResultRouteArgs>(name);
}

class SearchResultRouteArgs {
 const SearchResultRouteArgs({
 this.key,
 required this.query,
 });

 final Key? key;

 final String query;

 @override
 String toString() {
 return 'SearchResultRouteArgs{key: $key, query: $query}';
 }
}

/// generated route for
/// [SearchScreen]
class SearchRoute extends PageRouteInfo<void> {
 const SearchRoute({List<PageRouteInfo>? children})
 : super(
 SearchRoute.name,
 initialChildren: children,
 );

 static const String name = 'SearchRoute';

 static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [SearchTabPage]
class SearchTabRoute extends PageRouteInfo<void> {
 const SearchTabRoute({List<PageRouteInfo>? children})
 : super(
 SearchTabRoute.name,
 initialChildren: children,
 );

 static const String name = 'SearchTabRoute';

 static const PageInfo<void> page = PageInfo<void>(name);
}