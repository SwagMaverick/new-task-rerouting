import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:auto_route_nested_demo/router/app_router.dart';

@RoutePage()
class HomeScreen extends StatelessWidget {
 const HomeScreen({super.key});

 @override
 Widget build(BuildContext context) {
 return Scaffold(
 appBar: AppBar(title: const Text('Home')),
 body: Center(
 child: Column(
 mainAxisAlignment: MainAxisAlignment.center,
 children: [
 const Text(
 'Welcome to Home Tab',
 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
 ),
 const SizedBox(height: 32),
 ElevatedButton(
 onPressed: () => context.router.push(DetailsRoute()),
 child: const Text('Go to Details Screen'),
 ),
 ],
 ),
 ),
 );
 }
}