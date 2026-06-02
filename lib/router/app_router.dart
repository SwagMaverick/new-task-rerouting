import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:auto_route_nested_demo/screens/auth/login_screen.dart';
import 'package:auto_route_nested_demo/screens/auth/register_screen.dart';
import 'package:auto_route_nested_demo/screens/home/home_screen.dart';
import 'package:auto_route_nested_demo/screens/home/details_screen.dart';
import 'package:auto_route_nested_demo/screens/search/search_screen.dart';
import 'package:auto_route_nested_demo/screens/search/search_result_screen.dart';
import 'package:auto_route_nested_demo/screens/profile/profile_screen.dart';
import 'package:auto_route_nested_demo/screens/profile/edit_profile_screen.dart';
import 'package:auto_route_nested_demo/screens/main/main_shell.dart';
import 'package:auto_route_nested_demo/screens/main/tab_pages.dart';
import 'package:auto_route_nested_demo/services/auth_service.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page|Route,Route')
class AppRouter extends _$AppRouter {
 @override
 List<AutoRoute> get routes => [
 // Auth routes
 AutoRoute(
 page: LoginRoute.page,
 initial: true,
 ),
 AutoRoute(
 page: RegisterRoute.page,
 ),
 // Main app with nested tabs
 AutoRoute(
 page: MainRoute.page,
 children: [
 // Home Tab with nested routes
 AutoRoute(
 page: HomeTabRoute.page,
 children: [
 AutoRoute(page: HomeRoute.page, initial: true),
 AutoRoute(page: DetailsRoute.page),
 ],
 ),
 // Search Tab with nested routes
 AutoRoute(
 page: SearchTabRoute.page,
 children: [
 AutoRoute(page: SearchRoute.page, initial: true),
 AutoRoute(page: SearchResultRoute.page),
 ],
 ),
 // Profile Tab with nested routes
 AutoRoute(
 page: ProfileTabRoute.page,
 children: [
 AutoRoute(page: ProfileRoute.page, initial: true),
 AutoRoute(page: EditProfileRoute.page),
 ],
 ),
 ],
 ),
 ];
}

/// Guard to check if user is authenticated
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