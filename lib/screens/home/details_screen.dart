import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class DetailsScreen extends StatelessWidget {
 final String? details;

 const DetailsScreen({super.key, this.details});

 @override
 Widget build(BuildContext context) {
 return Scaffold(
 appBar: AppBar(title: const Text('Details')),
 body: Center(
 child: Column(
 mainAxisAlignment: MainAxisAlignment.center,
 children: [
 const Text(
 'Details Screen',
 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
 ),
 const SizedBox(height: 16),
 if (details != null)
 Text(
 'Details: $details',
 style: const TextStyle(fontSize: 16),
 ),
 const SizedBox(height: 32),
 const Text(
 'This screen is nested inside the Home Tab',
 textAlign: TextAlign.center,
 style: TextStyle(fontSize: 16, color: Colors.grey),
 ),
 const SizedBox(height: 32),
 Text(
 'Tab stack is independent. Other tabs maintain their own navigation.',
 textAlign: TextAlign.center,
 style: TextStyle(fontSize: 14, color: Colors.grey[600]),
 ),
 ],
 ),
 ),
 );
 }
}