import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:auto_route_nested_demo/services/auth_service.dart';
import 'package:auto_route_nested_demo/router/app_router.dart';

@RoutePage()
class ProfileScreen extends StatelessWidget {
 const ProfileScreen({super.key});

 @override
 Widget build(BuildContext context) {
 final user = AuthService().currentUser;

 return Scaffold(
 appBar: AppBar(title: const Text('Profile')),
 body: Padding(
 padding: const EdgeInsets.all(16.0),
 child: Column(
 children: [
 CircleAvatar(
 radius: 50,
 child: Text(
 user?.name[0].toUpperCase() ?? 'U',
 style: const TextStyle(fontSize: 32),
 ),
 ),
 const SizedBox(height: 24),
 Text(
 user?.name ?? 'Unknown User',
 style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
 ),
 const SizedBox(height: 8),
 Text(
 user?.email ?? 'No email',
 style: const TextStyle(fontSize: 14, color: Colors.grey),
 ),
 const SizedBox(height: 32),
 ElevatedButton(
 onPressed: () => context.router.push(const EditProfileRoute()),
 child: const Text('Edit Profile'),
 ),
 const SizedBox(height: 16),
 ElevatedButton.icon(
 onPressed: () async {
 await AuthService().logout();
 if (context.mounted) {
 context.router.replaceAll([const LoginRoute()]);
 }
 },
 icon: const Icon(Icons.logout),
 label: const Text('Logout'),
 style: ElevatedButton.styleFrom(
 backgroundColor: Colors.red,
 ),
 ),
 ],
 ),
 ),
 );
 }
}