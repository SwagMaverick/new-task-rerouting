import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:auto_route_nested_demo/router/app_router.dart';

@RoutePage()
class SearchScreen extends StatefulWidget {
 const SearchScreen({super.key});

 @override
 State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
 final _searchController = TextEditingController();

 @override
 void dispose() {
 _searchController.dispose();
 super.dispose();
 }

 void _handleSearch() {
 if (_searchController.text.isNotEmpty) {
 context.router.push(
 SearchResultRoute(query: _searchController.text),
 );
 }
 }

 @override
 Widget build(BuildContext context) {
 return Scaffold(
 appBar: AppBar(title: const Text('Search')),
 body: Padding(
 padding: const EdgeInsets.all(16.0),
 child: Column(
 children: [
 TextField(
 controller: _searchController,
 decoration: InputDecoration(
 labelText: 'Search something...',
 border: const OutlineInputBorder(),
 suffixIcon: IconButton(
 icon: const Icon(Icons.search),
 onPressed: _handleSearch,
 ),
 ),
 onSubmitted: (_) => _handleSearch(),
 ),
 const SizedBox(height: 32),
 const Text(
 'Recent Searches',
 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
 ),
 const SizedBox(height: 16),
 Expanded(
 child: ListView(
 children: [
 _buildSearchItem('Flutter'),
 _buildSearchItem('Navigation'),
 _buildSearchItem('AutoRoute'),
 _buildSearchItem('Nested Routes'),
 ],
 ),
 ),
 ],
 ),
 ),
 );
 }

 Widget _buildSearchItem(String query) {
 return ListTile(
 leading: const Icon(Icons.history),
 title: Text(query),
 onTap: () => context.router.push(SearchResultRoute(query: query)),
 );
 }
}