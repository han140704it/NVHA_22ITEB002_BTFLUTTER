// lib/screens/auth_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLogin = true;
  String _errorMessage = '';

  void _authenticate() async {
    final authService = Provider.of<AuthService>(context, listen: false);
    setState(() => _errorMessage = '');

    try {
      if (_isLogin) {
        await authService.signInWithEmail(_emailController.text, _passwordController.text);
      } else {
        await authService.registerWithEmail(_emailController.text, _passwordController.text);
      }
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().contains('firebase_auth')
            ? e.toString().split('] ')[1]
            : 'Đã xảy ra lỗi.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isLogin ? 'Đăng Nhập' : 'Đăng Ký'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
              TextField(
                controller: _passwordController,
                decoration: const InputDecoration(labelText: 'Mật khẩu'),
                obscureText: true,
              ),
              const SizedBox(height: 20),
              if (_errorMessage.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(_errorMessage, style: const TextStyle(color: Colors.red)),
                ),
              ElevatedButton(
                onPressed: _authenticate,
                child: Text(_isLogin ? 'Đăng Nhập' : 'Đăng Ký'),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    _isLogin = !_isLogin;
                    _errorMessage = '';
                  });
                },
                child: Text(_isLogin ? 'Chuyển sang Đăng Ký' : 'Chuyển sang Đăng Nhập'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}