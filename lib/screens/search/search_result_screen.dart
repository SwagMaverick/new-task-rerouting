import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class SearchResultScreen extends StatelessWidget {
 final String query;

 const SearchResultScreen({super.key, required this.query});

 @override
 Widget build(BuildContext context) {
 return Scaffold(
 appBar: AppBar(title: Text('Results for: $query')),
 body: Center(
 child: Column(
 mainAxisAlignment: MainAxisAlignment.center,
 children: [
 const Text(
 'Search Results',
 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
 ),
 const SizedBox(height: 16),
 Text(
 'Query: $query',
 style: const TextStyle(fontSize: 18),
 ),
 const SizedBox(height: 32),
 ListView.builder(
 shrinkWrap: true,
 itemCount: 5,
 itemBuilder: (context, index) {
 return ListTile(
 leading: const Icon(Icons.article),
 title: Text('Result ${index + 1}'),
 subtitle: Text('Result for "$query"'),
 trailing: const Icon(Icons.arrow_forward),
 );
 },
 ),
 const SizedBox(height: 32),
 Text(
 'This screen is nested in the Search Tab',
 textAlign: TextAlign.center,
 style: TextStyle(fontSize: 14, color: Colors.grey[600]),
 ),
 ],
 ),
 ),
 );
 }
}