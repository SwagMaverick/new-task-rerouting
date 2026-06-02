import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

/// Wrapper for Home Tab - manages its own navigation stack
@RoutePage()
class HomeTabPage extends StatelessWidget {
 const HomeTabPage({super.key});

 @override
 Widget build(BuildContext context) {
 return const AutoRouter();
 }
}

/// Wrapper for Search Tab - manages its own navigation stack
@RoutePage()
class SearchTabPage extends StatelessWidget {
 const SearchTabPage({super.key});

 @override
 Widget build(BuildContext context) {
 return const AutoRouter();
 }
}

/// Wrapper for Profile Tab - manages its own navigation stack
@RoutePage()
class ProfileTabPage extends StatelessWidget {
 const ProfileTabPage({super.key});

 @override
 Widget build(BuildContext context) {
 return const AutoRouter();
 }
}