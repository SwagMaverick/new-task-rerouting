import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:auto_route_nested_demo/services/auth_service.dart';

@RoutePage()
class EditProfileScreen extends StatefulWidget {
 const EditProfileScreen({super.key});

 @override
 State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
 late TextEditingController _nameController;
 late TextEditingController _bioController;
 bool _isLoading = false;

 @override
 void initState() {
 super.initState();
 final user = AuthService().currentUser;
 _nameController = TextEditingController(text: user?.name ?? '');
 _bioController = TextEditingController(text: user?.bio ?? '');
 }

 @override
 void dispose() {
 _nameController.dispose();
 _bioController.dispose();
 super.dispose();
 }

 Future<void> _handleSave() async {
 if (_nameController.text.isEmpty) {
 ScaffoldMessenger.of(context).showSnackBar(
 const SnackBar(content: Text('Name cannot be empty')),
 );
 return;
 }

 setState(() => _isLoading = true);

 try {
 final success = await AuthService().updateProfile(
 _nameController.text,
 _bioController.text,
 );

 if (!mounted) return;

 if (success) {
 ScaffoldMessenger.of(context).showSnackBar(
 const SnackBar(content: Text('Profile updated successfully')),
 );
 Navigator.pop(context);
 } else {
 ScaffoldMessenger.of(context).showSnackBar(
 const SnackBar(content: Text('Failed to update profile')),
 );
 }
 } finally {
 if (mounted) {
 setState(() => _isLoading = false);
 }
 }
 }

 @override
 Widget build(BuildContext context) {
 return Scaffold(
 appBar: AppBar(title: const Text('Edit Profile')),
 body: Padding(
 padding: const EdgeInsets.all(16.0),
 child: Column(
 children: [
 TextField(
 controller: _nameController,
 decoration: const InputDecoration(
 labelText: 'Name',
 border: OutlineInputBorder(),
 ),
 enabled: !_isLoading,
 ),
 const SizedBox(height: 16),
 TextField(
 controller: _bioController,
 decoration: const InputDecoration(
 labelText: 'Bio',
 border: OutlineInputBorder(),
 ),
 maxLines: 4,
 enabled: !_isLoading,
 ),
 const SizedBox(height: 24),
 ElevatedButton(
 onPressed: _isLoading ? null : _handleSave,
 child: _isLoading
 ? const SizedBox(
 height: 20,
 width: 20,
 child: CircularProgressIndicator(strokeWidth: 2),
 )
 : const Text('Save'),
 ),
 ],
 ),
 ),
 );
 }
}