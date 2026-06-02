import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:auto_route_nested_demo/services/auth_service.dart';
import 'package:auto_route_nested_demo/router/app_router.dart';

@RoutePage()
class LoginScreen extends StatefulWidget {
 const LoginScreen({super.key});

 @override
 State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
 final _emailController = TextEditingController();
 final _passwordController = TextEditingController();
 bool _isLoading = false;

 @override
 void dispose() {
 _emailController.dispose();
 _passwordController.dispose();
 super.dispose();
 }

 Future<void> _handleLogin() async {
 if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
 ScaffoldMessenger.of(context).showSnackBar(
 const SnackBar(content: Text('Please fill all fields')),
 );
 return;
 }

 setState(() => _isLoading = true);

 try {
 final success = await AuthService().login(
 _emailController.text,
 _passwordController.text,
 );

 if (!mounted) return;

 if (success) {
 context.router.replaceAll([const MainRoute()]);
 } else {
 ScaffoldMessenger.of(context).showSnackBar(
 const SnackBar(content: Text('Login failed')),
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
 appBar: AppBar(title: const Text('Login')),
 body: Padding(
 padding: const EdgeInsets.all(16.0),
 child: Column(
 mainAxisAlignment: MainAxisAlignment.center,
 children: [
 TextField(
 controller: _emailController,
 decoration: const InputDecoration(
 labelText: 'Email',
 border: OutlineInputBorder(),
 ),
 enabled: !_isLoading,
 ),
 const SizedBox(height: 16),
 TextField(
 controller: _passwordController,
 decoration: const InputDecoration(
 labelText: 'Password',
 border: OutlineInputBorder(),
 ),
 obscureText: true,
 enabled: !_isLoading,
 ),
 const SizedBox(height: 24),
 ElevatedButton(
 onPressed: _isLoading ? null : _handleLogin,
 child: _isLoading
 ? const SizedBox(
 height: 20,
 width: 20,
 child: CircularProgressIndicator(strokeWidth: 2),
 )
 : const Text('Login'),
 ),
 const SizedBox(height: 16),
 TextButton(
 onPressed: () => context.router.push(const RegisterRoute()),
 child: const Text('Don\'t have an account? Register'),
 ),
 ],
 ),
 ),
 );
 }
}